#!/bin/bash
cd ..
for i in tests/instructions/*/*/*.memdump; do
	make "$i";
done
