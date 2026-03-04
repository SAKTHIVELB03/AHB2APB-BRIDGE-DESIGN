# AHB2APB-BRIDGE-DESIGN

# BLOCK DIAGRAM OF AHB TO APB BRIDGE:
<img width="620" height="393" alt="image" src="https://github.com/user-attachments/assets/d4b55af1-7887-47d2-97a6-acacdd7b450e" />

# BRIDGE ARCHITECTURE:
<img width="950" height="483" alt="image" src="https://github.com/user-attachments/assets/39b4df1b-fc6a-4876-93d7-d37120e6cdd7" />

# APB BRIDGE:
<img width="940" height="581" alt="image" src="https://github.com/user-attachments/assets/547ab54f-8d95-4ab6-b635-84e01dc695c5" />

The AHB to APB bridge is an AHB slave, providing an interface between the high- speed AHB and the low-power APB. Read and write transfers on the AHB are converted into equivalent transfers on the APB. As the APB is not pipelined, then wait states are added during transfers to and from the APB when the AHB is required to wait for the APB. 

The main sections of this module are:
•	AHB slave bus interface
•	APB transfer state machine, which is independent of the device memory map 
•	APB output signal generation.
To add new APB peripherals, or alter the system memory map, only the address decode sections need to be modified.

# FUNCTION AND OPERATION OF MODULE:

The APB bridge responds to transaction requests from the currently granted AHB master. The AHB transactions are then converted into APB transactions
•	The AHB transactions with the HREADYout signal
•	The generation of all APB output signals.
The individual PSELX signals are decoded from HADDR, using the state machine to enable the outputs while the APB transaction is being performed.
If an undefined location is accessed, operation of the system continues as normal, but no peripherals are selected.


# STATE MACHINE FOR AHB TO APB INTERFACE:
<img width="925" height="545" alt="image" src="https://github.com/user-attachments/assets/ea99d1cf-6a0c-457e-9a02-3181d6e9f0c5" />

# •	ST_IDLE:
During this state the APB buses and PWRITE are driven with the last values they had, and PSEL and PENABLE lines are driven LOW. The ST_IDLE state is entered from:
Reset, when the system is initialized.
ST_RENABLE, ST_WENABLE, or ST_IDLE, when they are no peripheral transfer to perform.
	The next state is:
ST_READ, for a read transfer, when the AHB contains a valid APB write transfer ST_WWAIT, for a write transfer, when the AHB contains a valid APB write transfer.

# •	ST_READ
During this state the address is decoded and driven onto PADDR, the relevant PSEL line is driven HIGH, and PWRITE is driven LOW. A wait state is always inserted to ensure that the data phase of the current AHB transfer does not complete until the APB read data has been driven onto HRDATA.
The ST_READ state is entered from ST_IDLE, ST_RENABLE, ST_WENABLE, or ST_WENABLEP during a valid read transfer.
The next state will always be ST_RENABLE.

# •	ST_WWAIT:
This state is needed due to the pipelined structure of AHB transfers, to allow the AHB side of the write transfer to complete so that the write data becomes available on HWDATA. The APB write transfer is then started in the next clock cycle.
The ST_WWAIT state is entered from ST_IDLE, ST_RENABLE, or ST_WENABLE, during a valid write transfer.
The next state will always be ST_WRITE.

# •	ST_WRITE
During this state the address is decoded and driven onto PADDR, the relevant PSEL line is driven HIGH, and PWRITE is driven HIGH.
A wait state is not inserted, as a single write transfer can complete without affecting the АНВ.
The ST_WRITE state is entered from:
ST_WWAIT, when there are no further peripheral transfers to perform
ST_WENABLEP, when the currently pending peripheral transfer is a write, and there are no further transfers to perform.
The next state is:
ST_WENABLE, when there are no further peripheral transfers to perform ST_WENABLEP, when there is one further peripheral write transfer to perform.

# •	ST_WRITEP
During this state the address is decoded and driven onto PADDR, the relevant PSEL line is driven HIGH, and PWRITE is driven HIGH. A wait state is always inserted, as there must only ever be one pending transfer between the currently performed APB transfer and the currently driven AHB transfer. See the write transfer timing diagrams in the AMBA Specification (Rev 2.0) for more details.
The ST_WRITEP state is entered from:
ST_WWAIT, when there is a further peripheral transfer to perform.
ST_WENABLEP, when the currently pending peripheral transfer is a write, and there is a further transfer to perform.
The next state will always be ST_WENABLEP.

# •	ST_RENABLE:
During this state the PENABLE output is driven HIGH, enabling the current APB transfer. All other APB outputs remain the same as the previous cycle.
The ST_RENABLE state is always entered from ST_READ.
The next state is:
ST_READ, when there is a further peripheral read transfer to perform 
ST_WWAIT, when there is a further peripheral write transfer to perform 
ST_IDLE, when there are no further peripheral transfers to perform.

# •	ST_WENABLE:
During this state the PENABLE output is driven HIGH, enabling the current APB transfer. All other APB outputs remain the same as the previous cycle.
The ST_WENABLE state is always entered from ST_WRITE.
The next state is:
ST_READ, when there is a further peripheral read transfer to perform ST_WWAIT, when there is a further peripheral write transfer to perform ST_IDLE, when there are no further peripheral transfers to perform.

# •	ST_WENABLEP:
A wait state is inserted if the pending transfer is a read because, when a read follows a write, an extra wait state must be inserted to allow the write transfer to complete on the APB before the read is started.
The ST WENABLEP state is entered from:
ST_WRITE, when the currently driven AHB transfer is a peripheral transfer
ST_WRITEP, when there is a pending peripheral transfer following the current write.
The next state is:
ST_READ, when the pending transfer is a read
ST_WRITE, when the pending transfer is a write, and there are no further transfers to perform
ST_WRITEP, when the pending transfer is a write, and there is a further transfer to perform.

# OUTPUT WAVEFORM
<img width="940" height="268" alt="image" src="https://github.com/user-attachments/assets/350dad74-3cd0-40e5-ac6b-1b66eda256dc" />
<img width="940" height="155" alt="image" src="https://github.com/user-attachments/assets/0dc006dd-445a-4c75-986f-17aedf94143f" />
<img width="940" height="355" alt="image" src="https://github.com/user-attachments/assets/90b6fddd-92c0-403c-b423-150a97f26b71" />
<img width="940" height="278" alt="image" src="https://github.com/user-attachments/assets/7381797e-d5b8-4b71-b80f-08d56d77a397" />
<img width="940" height="220" alt="image" src="https://github.com/user-attachments/assets/d2ac8e89-90a7-49bc-b6b7-424eb7418379" />

