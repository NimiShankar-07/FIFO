# FIFO
# OBJECTIVE:
Implemented a parameterized synchronous FIFO in Verilog HDL featuring configurable depth, read/write control, full and empty flag generation, and ModelSim-based functional verification.
# FEATURES:
1.Parameterized FIFO depth and data width.
2.Synchronous read and write operations.
3.Full and empty flag generation.
4.Synchronous reset.
5.ModelSim testbench for verification.
6.Easy to integrate into digital designs.

# ALGORITHM:
1. Start.
2. 2. Initialize pointers and flags on reset.
3. If `write_en` is high and FIFO is not full, write data and increment the write pointer.
4. If `read_en` is high and FIFO is not empty, read data and increment the read pointer.
5. Update the **full** and **empty** flags.
6. Repeat for every clock cycle.
7. Stop.

# OUTPUT:
 <img width="657" height="211" alt="image" src="https://github.com/user-attachments/assets/bac2a808-e203-495a-a4bb-f7d4d57f4a5e" />

# RESULT:
The parameterized synchronous FIFO was successfully designed and implemented in Verilog HDL. The simulation results verified correct read and write operations, proper FIFO behavior (First-In, First-Out), and accurate generation of the full and empty status flags.




