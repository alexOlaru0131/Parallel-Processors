use crate::config::*;

#[repr(align(4))]
pub struct DmaBuffer(pub [u8; DMA_BYTES]);
