pub mod dma;
pub mod proxy;
pub mod spi;

use crate::proxy::*;
use crate::spi::*;
use std::error::Error;

// ********************main ********************
fn main() -> Result<(), Box<dyn Error>> {
    // dma proxy peripherical for data transfer
    let mut tx = Proxy::open("/dev/dma_proxy_tx")?;
    // dma proxy peripherical for data receive
    let mut rx = Proxy::open("/dev/dma_proxy_rx")?;

    // example message
    let sent: Vec<u8> = (0..100).map(|n| n as u8).collect();
    let received = transfer(&mut tx, &mut rx, &sent)?;

    if received != sent {
        return Err(format!(
            "echo diferit: trimis {} bytes, primit {} bytes",
            sent.len(),
            received.len()
        )
        .into());
    }

    println!("OK: echo corect pentru 100 bytes");
    Ok(())
}
