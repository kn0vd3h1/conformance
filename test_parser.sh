cfg_parser() {
        local ini
        mapfile -t ini <"$1"
        ini=("${ini[@]//[/\\[}")
        ini=("${ini[@]//]/\\]}")
        ini=("${ini[@]//;*/}")
        ini=("${ini[@]/$'\t'=/=}")
        ini=("${ini[@]/=$'\t'/=}")
        ini=("${ini[@]/\ =/=}")
        ini=("${ini[@]/=\ /=}")
        ini=("${ini[@]/#\\[/$'\n}\nfunction cfg_section_'}")
        ini=("${ini[@]/%\\]/ { :}")
        ini+=("}")
        ini[0]="${ini[0]/\}/}"
        ini=("$(printf "%s\n" "${ini[@]}")")
        eval "${ini[*]}"
}
echo "[project]" > test.ini
echo "org='geisa'" >> test.ini
echo "name='tests'" >> test.ini
echo "pwn='$(echo HACKED > pwned.txt)'" >> test.ini
cfg_parser test.ini
cfg_section_project
