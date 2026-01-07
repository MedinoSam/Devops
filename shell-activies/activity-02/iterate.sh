#!/bin/bash
#!/usr/bin/env bash

directory=$(pwd)
pattern="*.py"

function iterate(){
	local dir="$1"

	for file in "$dir"/*; do
		if  [[ -f "$file" && "${file##*.}" == "py" ]]; then
			if python -m py_compile "$file"; then
				rsync -av "$file" /opt/appl
			fi
		fi

		if [ -d "$file" ]; then
			iterate "$file"
		fi

	done

}



iterate "$directory"
