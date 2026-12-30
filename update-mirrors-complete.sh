_update_mirrors_complete() {
	local cur words letters countries i
	COMPREPLY=()
	cur="${COMP_WORDS[COMP_CWORD]}"
	letters="-S -L -h -R -V -C"
	words="--sync --list --help --restore --version"
	countries="Albania
Argentina
Armenia
Australia
Austria
Azerbaijan
Bangladesh
Belarus
Belgium
Brazil
Bulgaria
Cambodia
Canada
Chile
China
Colombia
Croatia
Czechia
Denmark
Ecuador
Estonia
Finland
France
Georgia
Germany
Greece
Hong Kong
Hungary
Iceland
India
Indonesia
Iran
Israel
Italy
Japan
Kazakhstan
Kenya
Latvia
Lithuania
Luxembourg
Malaysia
Mauritius
Mexico
Moldova
Morocco
Nepal
Netherlands
New Caledonia
New Zealand
North Macedonia
Norway
Paraguay
Philippines
Poland
Portugal
Romania
Russia
Réunion
Saudi Arabia
Serbia
Singapore
Slovakia
Slovenia
South Africa
South Korea
Spain
Sweden
Switzerland
Taiwan
Thailand
Tunisia
Türkiye
Ukraine
United Arab Emirates
United Kingdom
United States
Uzbekistan
Vietnam"

	case "$cur" in
		--*) mapfile -t COMPREPLY < <( compgen -W "$words" -- "$cur" );;
		-*) mapfile -t COMPREPLY < <( compgen -W "$letters" -- "$cur" );;
		*)
			for ((i=1; i<COMP_CWORD; i++)); do
				if [[ "${COMP_WORDS[i]}" == "-C" ]]; then
					compopt -o nosort 2>/dev/null
					mapfile -t COMPREPLY < <( grep -i -- "^$( printf '%s' "$cur" | sed 's/[][\.^$*+?(){}|]/\\&/g' )" <<< "$countries" )
					return 0
				fi
			done
			mapfile -t COMPREPLY < <( compgen -W "$letters" -- "$cur" );;
	esac
	return 0
}

complete -F _update_mirrors_complete -o filenames update-mirrors