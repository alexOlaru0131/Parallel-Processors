use crate::dma::*;
use std::{error::Error, ffi::CString, io, mem::size_of, ptr};

// ********************dma proxy ********************
// proxy is used for better communication between dma and linux userspace
// gives easier access to ram through the dma memory buffer
pub struct Proxy {
    // file descriptor
    fd: libc::c_int,

    mapping: *mut libc::c_void,

    mapping_len: usize,
}

impl Proxy {
    // reserve the linux peripherical for dma proxy
    pub fn open(path: &str) -> Result<Self, Box<dyn Error>> {
        let path = CString::new(path)?;
        let fd = unsafe { libc::open(path.as_ptr(), libc::O_RDWR) };
        if fd < 0 {
            return Err(io::Error::last_os_error().into());
        }

        // size of dma map
        let mapping_len = size_of::<Dma>() * BUFFER_COUNT;
        let mapping = unsafe {
            libc::mmap(
                ptr::null_mut(),
                mapping_len,
                libc::PROT_READ | libc::PROT_WRITE,
                libc::MAP_SHARED,
                fd,
                0,
            )
        };

        if mapping == libc::MAP_FAILED {
            let error = io::Error::last_os_error();
            unsafe { libc::close(fd) };
            return Err(error.into());
        }

        Ok(Self {
            fd,
            mapping,
            mapping_len,
        })
    }

    // cast to dma mapping to create dma buffers
    pub fn buffer(&mut self, index: usize) -> &mut Dma {
        assert!(index < BUFFER_COUNT);

        // unsafe
        unsafe { &mut *self.mapping.cast::<Dma>().add(index) }
    }

    // file descriptor for linux devices
    pub fn ioctl(&self, request: libc::c_ulong, index: &mut i32) -> io::Result<()> {
        let result = unsafe { libc::ioctl(self.fd, request, index) };
        if result < 0 {
            Err(io::Error::last_os_error())
        } else {
            Ok(())
        }
    }
}

// proxy drop
impl Drop for Proxy {
    fn drop(&mut self) {
        unsafe {
            libc::munmap(self.mapping, self.mapping_len);
            libc::close(self.fd);
        }
    }
}
