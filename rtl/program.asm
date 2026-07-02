# Initialize Registers

ADDI x1,x0,10

ADDI x2,x0,20

# Arithmetic

ADD x3,x1,x2

SUB x4,x2,x1

# Store

SW x3,0(x0)

# Load

LW x5,0(x0)

# Compare

BEQ x3,x5,LABEL

# Should be skipped

ADDI x6,x0,1

LABEL:

ADDI x7,x0,2

# Jump

JAL x0,END

# Should be skipped

ADDI x8,x0,3

END:

ADDI x9,x0,4