#!/bin/zsh

ME=${0##*/}

RAGE=rage
CFGDIR="${HOME}/.rg"

AGEFILEMARK='xage-encryption.org'

which "${RAGE}" 2>/dev/null 1>&2 || { echo "$ME: can't find "${RAGE}"." >&2 ; exit 1 }

[ -x "${CFGDIR}" ] || { echo "${ME}: Can't access config directory ${CFGDIR}." >&2 ; exit 1 }

[ $# -eq 3 ] || { echo "Usage: ${ME} -n NAME FILE" >&2 ; exit 2 }

FLAG="$1"
NAME="$2"
FILE="$3"

[ "x${FLAG}" = "x-n" ] || { echo "Usage: ${ME} -n NAME FILE" >&2 ; exit 2 }
[ -r "${FILE}" -a -w "${FILE}" ] || { echo "${ME}: can not read or write file '${FILE}'." >&2 ; exit 1 }

HEAD="x$(head -1 "${FILE}")"
HEAD="${HEAD%%/*}"

if [ "${HEAD}" = "${AGEFILEMARK}" ]
then
	echo "${ME}: going to decrypt ${FILE}"
	rage -d -i "${CFGDIR}/${NAME}.k" "${FILE}" | sponge "${FILE}"
	echo "${ME}: head -1 ${FILE} = '$(head -1 ${FILE})'"
else
	echo "${ME}: going to encrypt ${FILE}"
	rage -R "${CFGDIR}/${NAME}.r" "${FILE}" | sponge "${FILE}"
	echo "${ME}: head -4 ${FILE} = '$(head -4 ${FILE})'"
fi
