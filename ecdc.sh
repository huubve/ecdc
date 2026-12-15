#!/bin/zsh
# Name: ecdc 
# Purpose: wrapper around rage to simplify encrypting/decrypting simple files om MacOs.
# Copyright (C) 2026 Huub M.M. van Eijndhoven, The Netherlands
# E-maiL: huub@hetbouwraam.nl huubve@gmail.com huub@jessicahilhorst.nl
# 
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, in version 3 of the License.
# 
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
# 
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.


ME=${0##*/}

RAGE=rage
CFGDIR="${HOME}/.rg"

AGEFILEMARK='age-encryption.org'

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
if [ "${HEAD}" = "x${AGEFILEMARK}" ]
then
	echo "${ME}: going to decrypt ${FILE}"
	rage -d -i "${CFGDIR}/${NAME}.k" "${FILE}" | sponge "${FILE}"
	echo "${ME}: head -1 ${FILE} = '$(head -1 ${FILE})'"
else
	echo "${ME}: going to encrypt ${FILE}"
	rage -R "${CFGDIR}/${NAME}.r" "${FILE}" | sponge "${FILE}"
	echo "${ME}: head -4 ${FILE} = '$(head -4 ${FILE})'"
fi
