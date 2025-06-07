#!/usr/bin/env bash

mkdir -p comics

#region old code

# # prologue and prologue-22 don't work because the img src attribute url is malformed (has spaces)
# comic_url=https://www.sdamned.com/comic/part-one-to-hell-and-back

# while true
# do
#   comic_id=$(echo "$comic_url" | grep -oP '\/comic\/\K.*$')

#   echo "scraping $comic_url"
#   comic_html=$(curl -sL "$comic_url")

#   img_src=$(echo "$comic_html" | grep -oP 'src="\K\w+:\/\/www.sdamned.com\/comics\/[a-zA-Z0-9$\-_.+!*'\''(),]+(?=")')

#   matches=$(echo -n "$img_src" | grep -c '^')
#   if [ "$matches" -ne 1 ]
#   then
#     echo "Expected 1 match, got $matches"
#     exit 1
#   fi

#   img_src_extension=$(echo "$img_src" | grep -oP '\.[^.]*$')

#   file_dest="comics/$comic_id$img_src_extension"

#   if [ -e "$file_dest" ]
#   then
#     echo "$file_dest already exists, skipping..."
#   else
#     echo "downloading $img_src"
#     curl -sL "$img_src" -o "$file_dest"
#   fi

#   # get next comic
#   comic_url=$(echo "$comic_html" | grep -oP 'a href="\K\w+:\/\/www.sdamned.com\/comic\/[a-zA-Z0-9$\-_.+!*'\''(),]+')
# done

#endregion

# To populate the following array, run the following js script in the devtools console on an archive page (such as https://www.sdamned.com/comic/archive):
# ```js
# const elements = document.querySelectorAll("select");
# if (elements.length !== 1)
#   throw new Error(`Expected 1 select, got ${elements.length}`);

# const element = elements[0];

# console.log(
#   Array.from(element.options)
#     .map(option => option.value)
#     .filter(Boolean)
#     .join(' ')
# );
# ```js

comic_paths=(comic/prologue comic/prologue-22 comic/part-one-to-hell-and-back comic/1 comic/2 comic/3 comic/4 comic/5 comic/6 comic/7 comic/8 comic/9 comic/10 comic/11 comic/12 comic/13 comic/14 comic/15 comic/16 comic/17 comic/18 comic/19 comic/20 comic/21 comic/22 comic/23 comic/24 comic/25 comic/26 comic/27 comic/28 comic/29 comic/30 comic/31 comic/32 comic/33 comic/34 comic/35 comic/36 comic/37 comic/38 comic/39 comic/40 comic/41 comic/42 comic/43 comic/44 comic/45 comic/46 comic/47 comic/48 comic/49 comic/50 comic/51 comic/52 comic/53 comic/54 comic/55 comic/56 comic/57 comic/58 comic/59 comic/60 comic/61 comic/62 comic/63 comic/64 comic/65 comic/66 comic/67 comic/68 comic/69 comic/70 comic/71 comic/72 comic/73 comic/74 comic/75 comic/76 comic/77 comic/78 comic/79 comic/80 comic/81 comic/82 comic/83 comic/84 comic/85 comic/86 comic/87 comic/88 comic/89 comic/90 comic/91 comic/92 comic/93 comic/part-two-snow-angels comic/94 comic/95 comic/96 comic/97 comic/98 comic/99 comic/100 comic/101 comic/102 comic/103 comic/104 comic/105 comic/106 comic/107 comic/108 comic/109 comic/110 comic/111 comic/112 comic/113 comic/114 comic/115 comic/116 comic/117 comic/118 comic/119 comic/120 comic/121 comic/122 comic/123 comic/124 comic/125 comic/126 comic/127 comic/128 comic/129 comic/130 comic/131 comic/132 comic/133 comic/134 comic/135 comic/136 comic/137 comic/138 comic/139 comic/140 comic/141 comic/142 comic/143 comic/144 comic/145 comic/146 comic/147 comic/148 comic/149 comic/150 comic/151 comic/152 comic/153 comic/154 comic/155 comic/156 comic/157 comic/158 comic/159 comic/160 comic/161 comic/162 comic/163 comic/164 comic/165 comic/166 comic/167 comic/168 comic/169 comic/170 comic/171 comic/172 comic/173 comic/174 comic/175 comic/176 comic/177 comic/178 comic/179 comic/180 comic/181 comic/182 comic/183 comic/184 comic/185 comic/186 comic/187 comic/part-three-riverside-stories comic/188 comic/189 comic/190 comic/191 comic/192 comic/193 comic/194 comic/195 comic/196 comic/197 comic/198 comic/199 comic/200 comic/201 comic/202 comic/203 comic/204 comic/205 comic/206 comic/207 comic/208 comic/209 comic/210 comic/211 comic/212 comic/213 comic/214 comic/215 comic/216 comic/217 comic/218 comic/219 comic/220 comic/221 comic/222 comic/223 comic/224 comic/225 comic/226 comic/227 comic/228 comic/229 comic/230 comic/231 comic/232 comic/233 comic/234 comic/235 comic/236 comic/237 comic/238 comic/239 comic/240 comic/241 comic/242 comic/243 comic/244 comic/245 comic/246 comic/247 comic/248 comic/249 comic/250 comic/251 comic/252 comic/253 comic/254 comic/255 comic/256 comic/257 comic/258 comic/259 comic/260 comic/261 comic/262 comic/263 comic/264 comic/265 comic/266 comic/267 comic/268 comic/269 comic/270 comic/271 comic/272 comic/273 comic/part-four-love-and-war comic/274 comic/275 comic/276 comic/277 comic/278 comic/279 comic/280 comic/281 comic/282 comic/283 comic/284 comic/285 comic/286 comic/287 comic/288 comic/289 comic/290 comic/291 comic/292 comic/293 comic/294 comic/295 comic/296 comic/297 comic/298 comic/299 comic/300 comic/301 comic/302 comic/303 comic/304 comic/305 comic/306 comic/307 comic/308 comic/309 comic/310 comic/311 comic/312 comic/313 comic/314 comic/315 comic/316 comic/317 comic/318 comic/319 comic/320 comic/321 comic/322 comic/323 comic/324 comic/325 comic/326 comic/327 comic/328 comic/329 comic/330 comic/331 comic/332 comic/333 comic/334 comic/335 comic/336 comic/337 comic/338 comic/339 comic/340 comic/341 comic/342 comic/343 comic/344 comic/345 comic/346 comic/347 comic/348 comic/349 comic/350 comic/351 comic/352 comic/353 comic/354 comic/355 comic/356 comic/357 comic/358 comic/359 comic/360 comic/361 comic/362 comic/363 comic/364 comic/365 comic/366 comic/367 comic/368 comic/369 comic/370 comic/371 comic/372 comic/373 comic/374 comic/375 comic/376 comic/part-five-forgive-me comic/377 comic/378 comic/379 comic/380 comic/381 comic/382 comic/383 comic/384 comic/385 comic/386 comic/387 comic/388 comic/389 comic/390 comic/391 comic/392 comic/393 comic/394 comic/395 comic/396 comic/397 comic/398 comic/399 comic/400 comic/401 comic/402 comic/403 comic/404 comic/405 comic/406 comic/407 comic/408 comic/409 comic/410 comic/411 comic/412 comic/413 comic/414 comic/415 comic/416 comic/417 comic/418 comic/419 comic/420 comic/421 comic/422 comic/423 comic/424 comic/425 comic/426 comic/427 comic/428 comic/429 comic/430 comic/431 comic/432 comic/433 comic/434 comic/435 comic/436 comic/437 comic/438 comic/439 comic/440 comic/441 comic/442 comic/443 comic/444 comic/445 comic/446 comic/447 comic/448 comic/449 comic/450 comic/451 comic/452 comic/453 comic/454 comic/455 comic/456 comic/457 comic/458 comic/459 comic/460 comic/461 comic/462 comic/463 comic/464 comic/465 comic/466 comic/part-six-the-flower-festival comic/467 comic/468 comic/469 comic/470 comic/471 comic/472 comic/473 comic/474 comic/475 comic/476 comic/477 comic/478 comic/479 comic/480 comic/481 comic/482 comic/483 comic/484 comic/485 comic/486 comic/487 comic/488 comic/489 comic/490 comic/491 comic/492 comic/493 comic/494 comic/495 comic/496 comic/497 comic/498 comic/499 comic/500 comic/501 comic/502 comic/503 comic/504 comic/505 comic/506 comic/507 comic/508 comic/509 comic/510 comic/511 comic/512 comic/513 comic/514 comic/515 comic/516 comic/517 comic/518 comic/519 comic/520 comic/521 comic/522 comic/523 comic/524 comic/525 comic/526 comic/527 comic/528 comic/529 comic/530 comic/531 comic/532 comic/533 comic/534 comic/535 comic/536 comic/537 comic/538 comic/539 comic/540 comic/541 comic/542 comic/543 comic/544 comic/545 comic/546 comic/547 comic/548 comic/549 comic/550 comic/551 comic/552 comic/553 comic/554 comic/555 comic/556 comic/557 comic/558 comic/559 comic/560 comic/561 comic/562 comic/563 comic/564 comic/565 comic/566 comic/567 comic/568 comic/569 comic/570 comic/571 comic/part-seven comic/572 comic/573 comic/574 comic/575 comic/576 comic/577 comic/578 comic/579 comic/580 comic/581 comic/582 comic/583 comic/584 comic/585 comic/586 comic/587 comic/588 comic/589 comic/590 comic/591 comic/592 comic/593 comic/594 comic/595 comic/596 comic/597 comic/598 comic/599 comic/600 comic/601 comic/602 comic/603 comic/604 comic/605 comic/606 comic/607 comic/608 comic/609 comic/610 comic/611 comic/612 comic/613 comic/614 comic/615 comic/616 comic/617 comic/618 comic/619 comic/620 comic/621 comic/622 comic/623 comic/624 comic/625 comic/626 comic/627 comic/628 comic/629 comic/630 comic/631 comic/632 comic/633 comic/634 comic/635 comic/636 comic/637 comic/638 comic/639 comic/640 comic/641 comic/642 comic/643 comic/644 comic/645 comic/646 comic/647 comic/648 comic/649 comic/650 comic/651 comic/652 comic/653 comic/654 comic/655 comic/656 comic/657 comic/658 comic/659 comic/660 comic/661 comic/part-eight comic/662 comic/663 comic/664 comic/665 comic/666 comic/667 comic/668 comic/669 comic/670 comic/671 comic/672 comic/673 comic/674 comic/675 comic/676 comic/677 comic/678 comic/679 comic/680 comic/681 comic/682 comic/683 comic/684 comic/685 comic/686 comic/687 comic/688 comic/689 comic/690 comic/691 comic/692 comic/693 comic/694 comic/695 comic/696 comic/697 comic/698 comic/699 comic/700 comic/701 comic/702 comic/703 comic/704 comic/705 comic/706 comic/707 comic/708 comic/709 comic/710 comic/711 comic/712 comic/713 comic/714 comic/715 comic/716 comic/717 comic/718 comic/719 comic/720 comic/721 comic/722 comic/723 comic/724 comic/725 comic/726 comic/727 comic/728 comic/729 comic/730 comic/731 comic/732 comic/733 comic/734 comic/735 comic/736 comic/737 comic/738 comic/739 comic/740 comic/741 comic/742 comic/743 comic/744 comic/745 comic/746 comic/747 comic/748 comic/749 comic/750 comic/751 comic/752 comic/753 comic/754 comic/755 comic/756 comic/757 comic/part-nine comic/758 comic/759 comic/760 comic/761 comic/762 comic/763 comic/764 comic/765 comic/766 comic/767 comic/768 comic/769 comic/770 comic/771 comic/772 comic/773 comic/774 comic/775 comic/776 comic/777 comic/778 comic/779 comic/780 comic/781 comic/782 comic/783 comic/784 comic/785 comic/786 comic/787 comic/788 comic/789 comic/790 comic/791 comic/792 comic/793 comic/794 comic/795 comic/796 comic/797 comic/798 comic/799 comic/800 comic/801 comic/802 comic/803 comic/804 comic/805 comic/806 comic/807 comic/808 comic/809 comic/810 comic/811 comic/812 comic/813 comic/814 comic/815 comic/816 comic/817 comic/818 comic/819 comic/820 comic/821 comic/822 comic/823 comic/824 comic/825 comic/826 comic/827 comic/828 comic/829 comic/830 comic/831 comic/832 comic/833 comic/834 comic/835 comic/part-10 comic/836 comic/837 comic/838 comic/839 comic/840 comic/841 comic/842 comic/843 comic/844 comic/845 comic/846 comic/847 comic/848 comic/849 comic/850 comic/851 comic/852 comic/853 comic/854 comic/855 comic/856 comic/857 comic/858 comic/859 comic/860 comic/861 comic/862 comic/863 comic/864 comic/865 comic/866 comic/867 comic/868 comic/869 comic/870 comic/871 comic/872 comic/873 comic/874 comic/875 comic/876 comic/877 comic/878 comic/879 comic/880 comic/881 comic/882 comic/883 comic/884 comic/885 comic/886 comic/887 comic/888 comic/889 comic/890 comic/891 comic/892 comic/893 comic/894 comic/895 comic/896 comic/897 comic/898 comic/899 comic/900 comic/901 comic/902 comic/903 comic/904 comic/905 comic/906 comic/907 comic/908 comic/909 comic/910 comic/911 comic/912 comic/913 comic/914 comic/915 comic/916 comic/917 comic/918 comic/919 comic/920 comic/921 comic/922 comic/923 comic/924 comic/925 comic/926 comic/927 comic/928 comic/929 comic/930 comic/931 comic/932 comic/933 comic/934 comic/935 comic/936 comic/937 comic/938 comic/939 comic/940 comic/941 comic/942 comic/943 comic/944 comic/945 comic/946 comic/947-2 comic/948 comic/949 comic/950 comic/951 comic/952 comic/953 comic/954 comic/955 comic/956 comic/957 comic/958 comic/959 comic/960 comic/961 comic/962 comic/part-11 comic/963 comic/964 comic/965 comic/966 comic/967 comic/968 comic/969 comic/970 comic/971 comic/972 comic/973 comic/974 comic/975 comic/976 comic/977 comic/978 comic/979 comic/980 comic/981 comic/982 comic/983 comic/984 comic/985 comic/986 comic/987 comic/988 comic/989 comic/990 comic/991 comic/992 comic/993 comic/994 comic/995 comic/996 comic/997 comic/998 comic/999 comic/1000 comic/1001 comic/1002 comic/1003 comic/1004 comic/1005 comic/1006 comic/1007 comic/1008 comic/1009 comic/1010 comic/1011 comic/1012 comic/1013 comic/1014 comic/1015 comic/1016 comic/1017 comic/1017-2 comic/1018 comic/1020 comic/1021 comic/1022 comic/1023 comic/1024 comic/1025 comic/1026 comic/1027 comic/1027-2 comic/1029 comic/1030 comic/1031 comic/1032 comic/1033 comic/1034 comic/1035 comic/1036 comic/1037 comic/1038 comic/1039 comic/1040 comic/1041 comic/1042 comic/1043 comic/1044 comic/1045 comic/1046 comic/1047 comic/1048 comic/1049 comic/1050 comic/1051 comic/1052 comic/1053 comic/1054 comic/1055 comic/1056 comic/1057 comic/1058 comic/1059 comic/1060 comic/1061 comic/1062 comic/1063 comic/1064 comic/1065 comic/1066 comic/1067 comic/1068 comic/1069 comic/1070 comic/1071 comic/1072 comic/1073 comic/1074 comic/1075 comic/1076 comic/1077 comic/1078 comic/1079 comic/1080 comic/1081 comic/1082 comic/1083 comic/1084 comic/1085 comic/1086 comic/1087 comic/1088 comic/1089 comic/1090 comic/1091 comic/1092 comic/part-12 comic/1093 comic/1094 comic/1095 comic/1096 comic/1097 comic/1098 comic/1099 comic/1100 comic/1101 comic/1102 comic/1103 comic/1104 comic/1105 comic/1106 comic/1107 comic/1108 comic/1109 comic/1110 comic/1111 comic/1112 comic/1113 comic/1114 comic/1115 comic/1116 comic/1117 comic/1118 comic/1119 comic/1120 comic/1121 comic/1122 comic/1123 comic/1124 comic/1125 comic/1126 comic/1127 comic/1128 comic/1129 comic/1130 comic/1131 comic/1132 comic/1133 comic/1134 comic/1135 comic/1136 comic/1137 comic/1138 comic/1139 comic/1140 comic/1141 comic/1142 comic/1143 comic/1144 comic/1145 comic/1146 comic/1147 comic/1148 comic/1149 comic/1150 comic/1151 comic/1152 comic/1153 comic/1154 comic/1155 comic/1156)

crawl_comic () {
  path="$1"
  id=$(echo "$path" | grep -oP '\/\K[^/]*$')
  url="https://www.sdamned.com/$path"

  echo "scraping $url"
  html=$(wget -O- "$url")

  img_src=$(echo "$html" | grep -oP 'src="\K\w+:\/\/www.sdamned.com\/comics\/[^\/^"]+(?=")')
  
  matches=$(echo -n "$img_src" | grep -c '^')
  if [ "$matches" -ne 1 ]
  then
    echo "Expected 1 match, got $matches"
    exit 1
  fi

  img_src_extension=$(echo "$img_src" | grep -oP '\.[^.]*$')

  file_dest="comics/$id$img_src_extension"

  if [ -e "$file_dest" ]
  then
    echo "$file_dest already exists, skipping..."
  else
    echo "downloading $img_src"
    wget "$img_src" -O "$file_dest"
  fi
}

export -f crawl_comic

if command -v parallel
then
  # the number of jobs is inversely proportional to the time it takes
  # the number of jobs is directly proportional to the load on the server
  # tbh, the server could probably handle 50 concurrent requests
  # however, I wouldn't go past 10 to not get my ip banned
  parallel -j 10 --bar -- crawl_comic ::: "${comic_paths[@]}"
else
  echo "GNU Parallel not found, consider installing for much faster crawling"

  for comic in "${comic_paths[@]}"
  do
    crawl_comic "$comic"
  done
fi
