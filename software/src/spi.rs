use crate::dma::*;
use crate::proxy::*;

use std::{error::Error, mem::size_of};

// start data transfer request
const START_XFER: libc::c_ulong = (1 << 30)
    | ((size_of::<i32>() as libc::c_ulong) << 16)
    | ((b'a' as libc::c_ulong) << 8)
    | b'b' as libc::c_ulong;

// finish data transfer request
const FINISH_XFER: libc::c_ulong = (1 << 30)
    | ((size_of::<i32>() as libc::c_ulong) << 16)
    | ((b'a' as libc::c_ulong) << 8)
    | b'a' as libc::c_ulong;

// initialize transfer through proxies giving the total data
pub fn transfer(tx: &mut Proxy, rx: &mut Proxy, payload: &[u8]) -> Result<Vec<u8>, Box<dyn Error>> {
    if payload.len() > BUFFER_SIZE {
        return Err("cadru mai mare decât bufferul DMA".into());
    }

    {
        let buffer = tx.buffer(0);
        buffer.data[..payload.len()].copy_from_slice(payload);
        buffer.length = payload.len() as u32;
    }
    rx.buffer(0).length = payload.len() as u32;

    let mut index = 0;

    rx.ioctl(START_XFER, &mut index)?;
    tx.ioctl(START_XFER, &mut index)?;

    tx.ioctl(FINISH_XFER, &mut index)?;
    rx.ioctl(FINISH_XFER, &mut index)?;

    let buffer = rx.buffer(0);
    if buffer.status != 0 {
        return Err(format!("DMA RX a raportat status {}", buffer.status).into());
    }

    Ok(buffer.data[..payload.len()].to_vec())
}
