// =============================================================
// DFF Sequence Package
// Gom tất cả sequence files
// =============================================================
package dff_seq_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import dff_tb_pkg::*;

    // Sequences
    `include "dff_base_sequence.sv"
    `include "dff_reset_sequence.sv"
    `include "dff_reset_ebase_sequence.sv"
    `include "dff_all_ones_sequence.sv"
    `include "dff_all_zeros_sequence.sv"
    `include "dff_alternating_sequence.sv"
    `include "dff_reset_stress_sequence.sv"
endpackage
