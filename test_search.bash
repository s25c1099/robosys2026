#!/bin/bash
# SPDX-FileCopyrightText: 2026 Madoka Hori
# SPDX-License-Identifier: BSD-3-Clause

ng(){
    echo "${1}行目のテスト失敗"
    res=1
}

res=0

# 通常検索
out=$(echo -e "I like Python.\nI like Java.\nPython is fun.\nI study C." | ./search Python)
[ "$?" = 0 ] || ng "$LINENO"

expected=$(echo -e "I like Python.\nPython is fun.")
[ "${out}" = "${expected}" ] || ng "$LINENO"

# 検索結果なし
out=$(echo -e "I like Java.\nI study C." | ./search Python)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 引数不足
out=$(echo "I like Python." | ./search 2>/dev/null)
[ "$?" = 2 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# AND検索
out=$(echo "I like Python and Java." | ./search -m AND Python Java)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "I like Python and Java." ] || ng "$LINENO"

# OR検索
out=$(echo -e "I like Python.\nI like Java." | ./search -m OR Python Java)
[ "$?" = 0 ] || ng "$LINENO"
expected=$(echo -e "I like Python.\nI like Java.")
[ "${out}" = "${expected}" ] || ng "$LINENO"

# 大文字・小文字無視
out=$(echo "I LIKE PYTHON." | ./search -i python)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "I LIKE PYTHON." ] || ng "$LINENO"

# あいまい検索
out=$(echo "I like Pyhton." | ./search --fuzzy Python)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "I like Pyhton." ] || ng "$LINENO"

# ファイル指定
echo "I like Python." > test.txt
out=$(./search -f test.txt Python)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "I like Python." ] || ng "$LINENO"
rm -f test.txt

# 不正な閾値
./search --threshold 1.5 Python </dev/null 2>/dev/null
[ "$?" = 2 ] || ng "$LINENO"

# あいまい検索のAND
out=$(echo "I like Pyhton and Jvaa." | ./search --fuzzy -m AND Python Java)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "I like Pyhton and Jvaa." ] || ng "$LINENO"

# 赤色の色付け
out=$(echo "I like Python." | ./search --color Python)
[[ "${out}" == *$'\033[31m'* ]] || ng "$LINENO"

# 黄色の色付け
out=$(echo "I like Pyhton." | ./search --fuzzy --color Python)
[[ "${out}" == *$'\033[33m'* ]] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res
