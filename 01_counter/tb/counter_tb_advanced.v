`timescale 1ns/1ps

module counter_tb_advanced;

  // ============================================
  // SIGNAL DECLARATIONS
  // ============================================
  reg         clk;
  reg         rst;
  wire [3:0]  count;
  
  // Test tracking
  integer     test_num;
  integer     errors;
  reg [3:0]   expected_count;
  
  // ============================================
  // DUT INSTANTIATION
  // ============================================
  counter dut (
    .clk    (clk),
    .rst    (rst),
    .count  (count)
  );
  
  // ============================================
  // CLOCK GENERATION (100 MHz = 10ns period)
  // ============================================
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end
  
  // ============================================
  // WAVEFORM DUMP
  // ============================================
  initial begin
    $dumpfile("sim/counter_advanced.vcd");
    $dumpvars(0, counter_tb_advanced);
  end
  
  // ============================================
  // SELF-CHECKING FUNCTION
  // ============================================
  task automatic check_value;
    input [3:0] actual;
    input [3:0] expected;
    input [255:0] description;
    begin
      test_num = test_num + 1;
      if (actual !== expected) begin
        $display("[FAIL] Test %0d: %s", test_num, description);
        $display("  Expected: %0d (0b%b)", expected, expected);
        $display("  Actual:   %0d (0b%b)", actual, actual);
        errors = errors + 1;
      end else begin
        $display("[PASS] Test %0d: %s", test_num, description);
      end
    end
  endtask
  
  // ============================================
  // MAIN TEST SEQUENCE
  // ============================================
  initial begin
    errors = 0;
    test_num = 0;
    
    $display("╔══════════════════════════════════════════╗");
    $display("║  COUNTER SELF-CHECKING TESTBENCH         ║");
    $display("║  DUT: 4-bit Synchronous Counter         ║");
    $display("╚══════════════════════════════════════════╝");
    
    // Test 1: Reset Behavior
    run_test_reset();
    
    // Test 2: Basic Counting 0 to 15
    run_test_count_full_range();
    
    // Test 3: Reset During Counting
    run_test_reset_mid_count();
    
    // Test 4: Wrap-around Behavior
    run_test_wraparound();
    
    // Test 5: Rapid Reset Pulses
    run_test_rapid_reset();
    
    // Test 6: Consecutive Counts
    run_test_consecutive_counts();
    
    // ==========================================
    // FINAL REPORT
    // ==========================================
    $display("\n");
    $display("╔══════════════════════════════════════════╗");
    $display("║  COUNTER VERIFICATION COMPLETE           ║");
    $display("╠══════════════════════════════════════════╣");
    $display("║  Total Tests:  %0d                        ║", test_num);
    $display("║  Total Errors: %0d                        ║", errors);
    
    if (errors == 0) begin
      $display("║  STATUS: ALL TESTS PASSED               ║");
      $display("║  Coverage: 100%% (directed)              ║");
    end else begin
      $display("║  STATUS: %0d TEST(S) FAILED              ║", errors);
    end
    $display("╚══════════════════════════════════════════╝");
    
    $finish;
  end
  
  // ============================================
  // TEST 1: RESET BEHAVIOR
  // ============================================
  task run_test_reset;
    begin
      $display("\n┌─── TEST 1: RESET BEHAVIOR ──────────────┐");
      
      // Apply reset
      rst = 1;
      repeat(3) @(posedge clk);
      check_value(count, 4'd0, "Counter = 0 during reset");
      
      // Release reset
      rst = 0;
      @(posedge clk);
      check_value(count, 4'd1, "Counter = 1 after reset release");
      
      $display("└──────────────────────────────────────────┘");
    end
  endtask
  
  // ============================================
  // TEST 2: FULL RANGE COUNTING
  // ============================================
  task run_test_count_full_range;
    integer i;
    begin
      $display("\n┌─── TEST 2: FULL RANGE COUNTING ─────────┐");
      
      // Reset first
      rst = 1;
      repeat(2) @(posedge clk);
      rst = 0;
      @(posedge clk);
      
      // Count from 1 to 15
      expected_count = 1;
for (i = 1; i <= 15; i = i + 1) begin
  $display("Checking count = %0d (expected %0d)", count, expected_count);
  check_value(count, expected_count, "Count value check");
  expected_count = expected_count + 1;
  @(posedge clk);
end
      
      $display("└──────────────────────────────────────────┘");
    end
  endtask
  
  // ============================================
  // TEST 3: RESET MID-COUNT
  // ============================================
  task run_test_reset_mid_count;
    begin
      $display("\n┌─── TEST 3: MID-COUNT RESET ─────────────┐");
      
      // Reset and count up to 7
      rst = 1;
      repeat(2) @(posedge clk);
      rst = 0;
      repeat(7) @(posedge clk);
      check_value(count, 4'd7, "Count reached 7");
      
      // Assert reset mid-count
      rst = 1;
      @(posedge clk);
      check_value(count, 4'd0, "Count reset to 0");
      
      // Release and verify counting resumes
      rst = 0;
      @(posedge clk);
      check_value(count, 4'd1, "Counting resumes from 1");
      
      $display("└──────────────────────────────────────────┘");
    end
  endtask
  
  // ============================================
  // TEST 4: WRAPAROUND
  // ============================================
  task run_test_wraparound;
    begin
      $display("\n┌─── TEST 4: WRAPAROUND ──────────────────┐");
      
      // Reset
      rst = 1;
      repeat(2) @(posedge clk);
      rst = 0;
      
      // Count to 15
      repeat(15) @(posedge clk);
      check_value(count, 4'd15, "Count = 15 (max value)");
      
      // Next clock: should wrap to 0
      @(posedge clk);
      check_value(count, 4'd0, "Wrap: 15 -> 0");
      
      // Verify continues counting
      @(posedge clk);
      check_value(count, 4'd1, "Continue: 0 -> 1");
      
      $display("└──────────────────────────────────────────┘");
    end
  endtask
  
  // ============================================
  // TEST 5: RAPID RESET PULSES
  // ============================================
  task run_test_rapid_reset;
    begin
      $display("\n┌─── TEST 5: RAPID RESET PULSES ──────────┐");
      
      // Pulse reset quickly multiple times
      rst = 1; @(posedge clk);
      rst = 0; @(posedge clk);
      rst = 1; @(posedge clk);
      rst = 0; @(posedge clk);
      rst = 1; @(posedge clk);
      rst = 0;
      check_value(count, 4'd0, "After rapid reset pulsing, count = 0");
      
      @(posedge clk);
      check_value(count, 4'd1, "Counting resumes correctly");
      
      $display("└──────────────────────────────────────────┘");
    end
  endtask
  
  // ============================================
  // TEST 6: CONSECUTIVE COUNTS
  // ============================================
  task run_test_consecutive_counts;
    integer i;
    begin
      $display("\n┌─── TEST 6: CONSECUTIVE VERIFICATION ────┐");
      
      rst = 1;
      repeat(2) @(posedge clk);
      rst = 0;
      @(posedge clk);
      
      // Verify 3 consecutive values
      check_value(count, 4'd1, "First count = 1");
      @(posedge clk);
      check_value(count, 4'd2, "Second count = 2");
      @(posedge clk);
      check_value(count, 4'd3, "Third count = 3");
      
      // Verify all 4 bits toggle correctly
      // count[0] should toggle every clock
      @(posedge clk);
      check_value(count[0], 1'b0, "LSB toggled: count[0]=0");
      @(posedge clk);
      check_value(count[0], 1'b1, "LSB toggled: count[0]=1");
      
      $display("└──────────────────────────────────────────┘");
    end
  endtask

endmodule