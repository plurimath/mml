//! Mml Native Extension
//!
//! The MRI tier of mml: it compiles the engine's mml-rs crate
//! with its magnus bindings enabled.

use magnus::{Error, Ruby};

/// Initialize the Mml native extension
///
/// This sets up Mml::Native with the transport queries and the v3/v4
/// parse-and-serialize round trips from mml-rs.
#[magnus::init]
fn init(ruby: &Ruby) -> Result<(), Error> {
    // The native surface is Ractor-callable: a round trip is strings in,
    // strings out, and no Ruby object is retained across a call.
    unsafe { rb_sys::rb_ext_ractor_safe(true) };

    mml_rs::ruby::init(ruby)
}
