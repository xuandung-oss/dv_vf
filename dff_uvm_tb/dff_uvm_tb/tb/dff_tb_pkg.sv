// =============================================================
// DFF Testbench Package
// Gom tất cả TB components theo thứ tự dependency
// =============================================================
package dff_tb_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    // TB Components (theo thứ tự dependency)
    `include "transaction.sv"
    `include "sequencer.sv"
    `include "driver.sv"
    `include "monitor.sv"
    `include "scoreboadr.sv"
    `include "agent.sv"
    `include "environment.sv"
endpackage
