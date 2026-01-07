#!/bin/bash
#!/usr/bin/env bash

directory=$(pwd)
pattern="*.py"
pythonserver="/home/devops/orion/shell-activies/activity-04/pythonserver"


function diretoryExists(){
	local dir="$1"
	local pyserver="$2"

	for file in "$dir"/*; do
		if [[ "$file" == "$pyserver" ]]; then
			return 0
        	fi
	done

}

function fixSyntax() {
	local file="$1"
	
	cd pythonserver
	if [ -z "$(git branch --list fixpythonLint)" ]; then
		git checkout -b fixpythonLint
	fi
	vim "$file"
	git add "$file"
	git commit -m "fix: corrige erros de syntax em $file"
	
	cd ..

}

function iterate(){
        local dir="$1"

        for file in "$dir"/*; do
                if  [[ -f "$file" && "${file##*.}" == "py" ]]; then
                        if ! python -m py_compile "$file"; then
				fixSyntax "$file"
                        fi
                fi

                if [ -d "$file" ]; then
                        iterate "$file"
                fi

        done

}


if diretoryExists "$directory" "$pythonserver"; then
	rm -rf "${pythonserver}"
fi

git clone https://github.com/fabricfc/pythonserver

iterate "$directory"

cd pythonserver
git checkout main
git merge fixpythonLint

rsync -av "$(pwd)" /opt/appl
cd /opt/appl/pythonserver
python main.py &
pid=$!

sleep 2

curl http://localhost:3333


kill -9 "$pid"
