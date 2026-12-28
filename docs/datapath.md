
flowchart TB
    PC["PC"]
    IM["Instruction Memory"]
    DEC["Instruction Fields"]
    CU["Control Unit"]
    IMM["Immediate Generator"]
    RF["Register File"]
    MUXA["ALU B MUX"]
    ALU["ALU"]
    DM["Data Memory"]
    MUXW["Writeback MUX"]
    CMP["Equality Comparator"]
    NEXT["PC Selection Logic"]

    PC --> IM
    IM --> DEC
    DEC --> CU
    DEC --> RF
    DEC --> IMM
    CU --> RF
    CU --> MUXA
    CU --> ALU
    CU --> DM
    CU --> NEXT

    RF -->|"Operand A"| ALU
    RF -->|"Operand B"| MUXA
    IMM --> MUXA
    MUXA --> ALU

    ALU -->|"Result / Address"| DM
    RF -->|"Store data"| DM

    ALU --> MUXW
    DM --> MUXW
    MUXW -->|"Register write data"| RF

    RF --> CMP
    CMP -->|"Equal / Not equal"| NEXT
    DEC -->|"Branch offset / Jump target"| NEXT
    NEXT -->|"Next PC"| PC
