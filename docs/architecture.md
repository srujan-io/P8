
flowchart TB
    PC["Program Counter<br/>8-bit"]
    IM["Instruction Memory<br/>256 × 16-bit"]
    CU["Control Unit<br/>Opcode Decoder"]
    RF["Register File<br/>8 × 8-bit"]
    ALU["ALU<br/>8-bit"]
    DM["Data Memory<br/>256 × 8-bit"]
    WB["Writeback MUX"]
    PCU["Next-PC Logic<br/>Increment / Branch / Jump"]

    PC -->|"Instruction address"| IM
    IM -->|"16-bit instruction"| CU
    IM -->|"Register fields"| RF
    CU -->|"Control signals"| RF
    CU -->|"ALU control"| ALU
    RF -->|"Operands"| ALU
    ALU -->|"Address / result"| DM
    RF -->|"Store data"| DM
    DM -->|"Read data"| WB
    ALU -->|"ALU result"| WB
    WB -->|"Writeback data"| RF
    RF -->|"Branch comparison"| PCU
    CU -->|"Branch / Jump / PCWrite"| PCU
    IM -->|"Offset / Jump target"| PCU
    PCU -->|"Next PC"| PC
