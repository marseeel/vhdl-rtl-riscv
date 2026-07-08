#!/bin/bash

for i in tests/instructions/*/*/*.memdump; do
	if [[ "$i" == *"recursion"* ]]; then
		continue
	fi
	make "$i";
done
