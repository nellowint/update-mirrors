#!/bin/bash
# Maintainer: Wellinton Vieira <wellintonvieira.office@gmail.com>
# A simple command line (CLI) tool designed to simplify updating mirrors of Arch Linux-based systems.

set -o pipefail

option="$1"
limit_mirrors="$2"
filter_country="$3"
country_args=("${@:4}")
pkgname="update-mirrors"
pkgver="1.27"
author="nellowint"
base_url="https://archlinux.org"
directory="$HOME/.$pkgname"
mirrorlist_file="$directory/mirrorlist"
mirrorlist_backup="$directory/mirrorlist.backup"

declare -A country_codes=(
	[albania]=AL [argentina]=AR [armenia]=AM [australia]=AU [austria]=AT [azerbaijan]=AZ
	[bangladesh]=BD [belarus]=BY [belgium]=BE [brazil]=BR [bulgaria]=BG
	[cambodia]=KH [canada]=CA [chile]=CL [china]=CN [colombia]=CO [croatia]=HR [czechia]=CZ
	[denmark]=DK [ecuador]=EC [estonia]=EE [finland]=FI [france]=FR
	[georgia]=GE [germany]=DE [greece]=GR [hong kong]=HK [hungary]=HU
	[iceland]=IS [india]=IN [indonesia]=ID [iran]=IR [israel]=IL [italy]=IT [japan]=JP
	[kazakhstan]=KZ [kenya]=KE [latvia]=LV [lithuania]=LT [luxembourg]=LU
	[malaysia]=MY [mauritius]=MU [mexico]=MX [moldova]=MD [morocco]=MA
	[nepal]=NP [netherlands]=NL [new caledonia]=NC [new zealand]=NZ [north macedonia]=MK [norway]=NO
	[paraguay]=PY [philippines]=PH [poland]=PL [portugal]=PT [romania]=RO [russia]=RU
	[réunion]=RE [reunion]=RE [saudi arabia]=SA [serbia]=RS [singapore]=SG
	[slovakia]=SK [slovenia]=SI [south africa]=ZA [south korea]=KR [spain]=ES
	[sweden]=SE [switzerland]=CH [taiwan]=TW [thailand]=TH [tunisia]=TN
	[türkiye]=TR [turkiye]=TR [ukraine]=UA [united arab emirates]=AE
	[united kingdom]=GB [united states]=US [uzbekistan]=UZ [vietnam]=VN
)

GREEN=""
PINK=""
BLUE=""
BOLD=""
RESET=""

if [[ -t 1 && -n ${TERM:-} && $TERM != "dumb" ]] && command -v tput >/dev/null 2>&1; then
	GREEN=$(tput setaf 2)
	PINK=$(tput setaf 5)
	BLUE=$(tput setaf 6)
	BOLD=$(tput bold)
	RESET=$(tput sgr0)
fi

function print_manual {
	echo "use:	$pkgname <operation>"
	echo "operations:"
	echo "$pkgname {-S   --sync      } [number of mirrors]"
	echo "$pkgname {-S   --sync      } [number of mirrors] -C [country names or acronyms]"
	echo "$pkgname {-L   --list      }"
	echo "$pkgname {-h   --help      }"
	echo "$pkgname {-R   --restore   }"
	echo "$pkgname {-V   --version   }"
}

function print_version {
	echo "$BOLD$PINK$pkgname $RESET$BOLD$GREEN$pkgver$RESET"
	echo "2019-$( date +"%Y" ) VWTeam Developers"
	echo "this is free software: you are free to change and redistribute it."
	echo "learn more at https://github.com/$author/$pkgname "
}

function print_error {
	echo "invalid option, consult manual with command $pkgname --help" >&2
	return 1
}

function print_error_number {
	echo "invalid number of mirrors, consult manual with command $pkgname --help" >&2
	return 1
}

function print_error_connection {
	echo "no internet connection!" >&2
	return 1
}

function print_error_country {
	echo "unknown country: $1, consult manual with command $pkgname --help" >&2
	return 1
}

function print_error_filter {
	echo "failed to fetch mirrors, check your connection or the country filter" >&2
	return 1
}

function country_to_code {
	local name="${1,,}"
	if [[ -n ${country_codes[$name]} ]]; then
		echo "${country_codes[$name]}"
	elif [[ $1 =~ ^[A-Za-z]{2}$ ]]; then
		echo "${1^^}"
	fi
}

function print_mirrors {
	cat /etc/pacman.d/mirrorlist
}

function check_connection {
	local status_code
	status_code=$( curl -fsSL -o /dev/null -w "%{http_code}" --connect-timeout 10 --max-time 30 "$base_url" ) || return 1
	[[ "$status_code" == "200" ]]
}

function update_mirrors {
	if ! verify_limit_mirrors; then
		print_error_number
		return 1
	fi
	if [[ -n $filter_country && $filter_country != "-C" ]]; then
		print_error
		return 1
	fi
	if [[ $filter_country == "-C" && ${#country_args[@]} -eq 0 ]]; then
		echo "no country specified, consult manual with command $pkgname --help" >&2
		return 1
	fi
	if ! check_connection; then
		print_error_connection
		return 1
	fi
	mkdir -p "$directory"
	echo "$BOLD$BLUE::$RESET$BOLD updating mirror list, please wait..."$RESET
	local date_update
	date_update=$( date +'Mirrorlist updated %d/%m/%Y %H:%M:%S' )
	local country_option="country=all&protocol"
	local country code

	if [[ $filter_country == "-C" ]]; then
		country_option=""
		for country in "${country_args[@]}"; do
			code=$( country_to_code "$country" )
			if [[ -z $code ]]; then
				print_error_country "$country"
				return 1
			fi
			country_option+="country=$code&"
		done
		country_option+=protocol
	fi

	local url="$base_url/mirrorlist/?$country_option=https&ip_version=4&use_mirror_status=on"
	local raw_file
	raw_file=$( mktemp ) || return 1
	if ! curl -fsS --connect-timeout 10 --max-time 60 -o "$raw_file" "$url"; then
		rm -f "$raw_file"
		print_error_connection
		return 1
	fi

	sed 's/#Server/Server/' "$raw_file" | grep "^Server" | head -n "$((10#$limit_mirrors))" > "$mirrorlist_file"
	rm -f "$raw_file"
	if [[ ! -s "$mirrorlist_file" ]]; then
		rm -f "$mirrorlist_file"
		print_error_filter
		return 1
	fi
	sed -i "1i ##\n## Arch Linux repository mirrorlist\n## Filtered by mirror score from mirror status page\n## Generated on $date_update\n##\n" "$mirrorlist_file"

	if [[ ! -f "$mirrorlist_backup" ]]; then
		cp -p /etc/pacman.d/mirrorlist "$mirrorlist_backup"
	fi
	sudo install -m 644 -o root -g root "$mirrorlist_file" /etc/pacman.d/mirrorlist
	rm -f "$mirrorlist_file"
	sudo rm -f /etc/pacman.d/mirrorlist.pacnew
	echo "$BOLD$BLUE::$RESET$BOLD mirrorlist updated successfully!"$RESET
}

function verify_limit_mirrors {
	local regex='^[0-9]+$'
	if [[ $limit_mirrors =~ $regex ]] && (( 10#$limit_mirrors > 0 )); then
		return 0
	fi
	return 1
}

function restore_mirrors {
	if [[ -f "$mirrorlist_backup" ]]; then
		sudo install -m 644 -o root -g root "$mirrorlist_backup" /etc/pacman.d/mirrorlist
		rm -f "$mirrorlist_backup"
		echo "$BOLD$BLUE::$RESET$BOLD mirrorlist restored successfully!"$RESET
	else
		echo "no backup found, run $pkgname --sync first" >&2
		return 1
	fi
}

case $option in
	"--sync"|"-S"		) update_mirrors ;;
	"--list"|"-L"		) print_mirrors ;;
	"--help"|"-h"		) print_manual ;;
	"--restore"|"-R"    ) restore_mirrors ;;
	"--version"|"-V" 	) print_version ;;
	*) print_error ;;
esac
