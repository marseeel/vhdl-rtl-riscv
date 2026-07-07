#!/bin/bash
PYTHON=RISCV-RV32I-Assembler/venv/bin/python3
VHDLC=$1
WORKDIR=$2
TESTFILE=$3
TESTNAME=$(echo "$TESTFILE" | cut -d / -f 4)
ASM=RISCV-RV32I-Assembler/src/rvi.py
OUTDIR=output
TMPDIR=$OUTDIR/tmp
TMPASM=$TMPDIR/a.b
OUTTRACE=$OUTDIR/Trace.txt
OUTREGDUMP=$OUTDIR/RegDump.txt
OUTMEMDUMP=$OUTDIR/MemDump.txt
INSDIR=$(echo "$TESTFILE" | cut -d / -f 1-4)
NCOMPARED=0
EXITCODE=0


echo "Test $TESTNAME"
# Clear tmp dir
rm -rf "$TMPDIR"
mkdir -p "$TMPDIR"
rm -f program_memory.b

$PYTHON $ASM -o $TMPASM $TESTFILE > /dev/null
if test $? -ne 0;
then
  echo "Assembling $TESTFILE failed!"
  exit 255
fi

mv $TMPASM program_memory.b
if test $? -ne 0;
then
  echo "Assembling $TESTFILE failed!"
  exit 255
fi

$VHDLC -r --workdir=$WORKDIR cpu
if test $? -ne 0;
then
  echo "Assembling $TESTFILE failed!"
  exit 255
fi

if test -s $INSDIR/test.trace
then
  NCOMPARED=$(expr $NCOMPARED + 1)
  cmp -b $INSDIR/test.trace $OUTTRACE
  EXITCODE=$(expr $EXITCODE + $?)
fi

if test -s $INSDIR/test.regdump
then
  NCOMPARED=$(expr $NCOMPARED + 1)
  cmp -b $INSDIR/test.regdump $OUTREGDUMP
  EXITCODE=$(expr $EXITCODE + $?)
fi

if test -s $INSDIR/test.memdump
then
  NCOMPARED=$(expr $NCOMPARED + 1)
  cmp -b $INSDIR/test.memdump $OUTMEMDUMP
  EXITCODE=$(expr $EXITCODE + $?)
fi

if test $NCOMPARED -eq 0
then
  echo "WARNING: Nothing was compared in test $TESTNAME"
fi

if test $EXITCODE -eq 0
then
  echo "Test $TESTNAME PASSED"
else
  echo "Test $TESTNAME FAILED"
fi

exit $EXITCODE
