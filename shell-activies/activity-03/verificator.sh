#!/bin/bash
#!/usr/bin/env bash

directory=$(pwd)
pattern="*.py"

function iterate(){
        local dir="$1"

        for file in "$dir"/*; do
                if  [[ -f "$file" && "${file##*.}" == "py" ]]; then
                        if python -m py_compile "$file"; then
				git add "$file"
				git commit -m "autocommit of file "$file""
                                
                        fi
                fi
        done

}

iterate "$directory"
