#!/bin/bash

for i in tests/instructions/*/*/*.memdump; do
	make "$i";
done
