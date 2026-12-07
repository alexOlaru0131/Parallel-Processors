pub const BUFFER_SIZE: usize = 128 * 1024;
pub const BUFFER_COUNT: usize = 32;

// ********************dma ********************
// through dma are initialized spi transfers with a data buffer
#[repr(C)]
pub struct Dma {
    pub data: [u8; BUFFER_SIZE],

    // status of buffer: full/empty
    pub status: i32,

    // length of data
    pub length: u32,

    // no fking idea
    pub reserved: [u32; 2],
}
