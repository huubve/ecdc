
# Purpose: piece of shell text for a Finder document quick acion in Automator on MacOs
#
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

. ${HOME}/.zshrc

#  Pop up a native macOS dialog box to get the basename of the file with the key
KEYSETNAME=$(osascript -e 'text returned of (display dialog "Enter key-set name:" default answer "hve" with title "Rage Encrypt Decrypt")' 2>/dev/null)

# 2. Exit cleanly if you clicked "Cancel"
if [[ $? -ne 0 ]]; then
    exit 0
fi

for THEFILE in "$@"
do
	${HOME}/bin/ecdc -n "${KEYSETNAME}" "${THEFILE}"
done


