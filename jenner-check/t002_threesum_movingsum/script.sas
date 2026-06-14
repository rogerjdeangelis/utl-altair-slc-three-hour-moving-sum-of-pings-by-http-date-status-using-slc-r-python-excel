/* Source: utl-altair-slc-...-using-slc-r-python-excel.sas (the THREESUM result) */
/* The repo computes a three-hour moving sum of PINGS within each              */
/* (HTTP, DATE, STATUS) group, ordered by PRIMARYKEY, using SQLite/R/Python    */
/* window functions (SUM(pings) OVER ... ROWS BETWEEN 2 PRECEDING AND CURRENT  */
/* ROW, emitted only when the window holds three rows). This is the same       */
/* calculation expressed as a Base SAS DATA step with BY-group LAG.            */
data move;
  input primarykey http $ date & $9. status hour pings @@;
cards4;
001 GETS 1st July  200 01 02 002 GETS 1st July  200 02 01 003 GETS 1st July  200 03 17 004 GETS 1st July  200 04 08
005 GETS 1st July  200 05 10 006 GETS 1st July  200 06 22 007 GETS 1st July  200 07 11 008 GETS 1st July  200 08 20
009 GETS 1st July  200 09 15 010 GETS 1st July  200 10 22 011 GETS 1st July  200 11 24 012 GETS 1st July  200 12 01
013 GETS 1st July  200 13 17 014 GETS 1st July  200 14 03 015 GETS 1st July  200 15 14 016 GETS 1st July  200 16 14
017 GETS 1st July  200 17 02 018 GETS 1st July  200 18 20 019 GETS 1st July  200 19 23 020 GETS 1st July  200 20 03
021 GETS 1st July  200 21 09 022 GETS 1st July  200 22 23 023 GETS 1st July  200 23 13 024 GETS 1st July  200 24 07
025 GETS 2nd July  200 01 19 026 GETS 2nd July  200 02 06 027 GETS 2nd July  200 03 01 028 GETS 2nd July  200 04 01
029 GETS 2nd July  200 05 22 030 GETS 2nd July  200 06 07 031 GETS 2nd July  200 07 16 032 GETS 2nd July  200 08 06
033 GETS 2nd July  200 09 16 034 GETS 2nd July  200 10 02 035 GETS 2nd July  200 11 18 036 GETS 2nd July  200 12 17
037 GETS 2nd July  200 13 18 038 GETS 2nd July  200 14 19 039 GETS 2nd July  200 15 18 040 GETS 2nd July  200 16 10
041 GETS 2nd July  200 17 19 042 GETS 2nd July  200 18 18 043 GETS 2nd July  200 19 06 044 GETS 2nd July  200 20 15
045 GETS 2nd July  200 21 23 046 GETS 2nd July  200 22 12 047 GETS 2nd July  200 23 14 048 GETS 2nd July  200 24 01
049 GETS 3rd July  200 01 23 050 GETS 3rd July  200 02 04 051 GETS 3rd July  200 03 22 052 GETS 3rd July  200 04 24
053 GETS 3rd July  200 05 20 054 GETS 3rd July  200 06 07 055 GETS 3rd July  200 07 18 056 GETS 3rd July  200 08 20
057 GETS 3rd July  200 09 16 058 GETS 3rd July  200 10 08 059 GETS 3rd July  200 11 12 060 GETS 3rd July  200 12 19
061 GETS 3rd July  200 13 05 062 GETS 3rd July  200 14 10 063 GETS 3rd July  200 15 02 064 GETS 3rd July  200 16 05
065 GETS 3rd July  200 17 17 066 GETS 3rd July  200 18 18 067 GETS 3rd July  200 19 23 068 GETS 3rd July  200 20 07
069 GETS 3rd July  200 21 19 070 GETS 3rd July  200 22 12 071 GETS 3rd July  200 23 04 072 GETS 3rd July  200 24 08
073 GETS 1st July  500 01 09 074 GETS 1st July  500 02 18 075 GETS 1st July  500 03 24 076 GETS 1st July  500 04 22
077 GETS 1st July  500 05 22 078 GETS 1st July  500 06 07 079 GETS 1st July  500 07 03 080 GETS 1st July  500 08 21
081 GETS 1st July  500 09 11 082 GETS 1st July  500 10 04 083 GETS 1st July  500 11 19 084 GETS 1st July  500 12 14
085 GETS 1st July  500 13 01 086 GETS 1st July  500 14 18 087 GETS 1st July  500 15 02 088 GETS 1st July  500 16 19
089 GETS 1st July  500 17 13 090 GETS 1st July  500 18 04 091 GETS 1st July  500 19 02 092 GETS 1st July  500 20 07
093 GETS 1st July  500 21 07 094 GETS 1st July  500 22 09 095 GETS 1st July  500 23 11 096 GETS 1st July  500 24 10
097 GETS 2nd July  500 01 03 098 GETS 2nd July  500 02 19 099 GETS 2nd July  500 03 17 100 GETS 2nd July  500 04 05
101 GETS 2nd July  500 05 21 102 GETS 2nd July  500 06 17 103 GETS 2nd July  500 07 15 104 GETS 2nd July  500 08 14
105 GETS 2nd July  500 09 20 106 GETS 2nd July  500 10 19 107 GETS 2nd July  500 11 15 108 GETS 2nd July  500 12 22
109 GETS 2nd July  500 13 23 110 GETS 2nd July  500 14 19 111 GETS 2nd July  500 15 09 112 GETS 2nd July  500 16 04
113 GETS 2nd July  500 17 09 114 GETS 2nd July  500 18 24 115 GETS 2nd July  500 19 09 116 GETS 2nd July  500 20 13
117 GETS 2nd July  500 21 01 118 GETS 2nd July  500 22 03 119 GETS 2nd July  500 23 08 120 GETS 2nd July  500 24 07
121 POST 1st July  301 01 15 122 POST 1st July  301 02 15 123 POST 1st July  301 03 05 124 POST 1st July  301 04 02
125 POST 1st July  301 05 13 126 POST 1st July  301 06 07 127 POST 1st July  301 07 01 128 POST 1st July  301 08 17
129 POST 1st July  301 09 18 130 POST 1st July  301 10 04 131 POST 1st July  301 11 05 132 POST 1st July  301 12 12
133 POST 1st July  301 13 14 134 POST 1st July  301 14 07 135 POST 1st July  301 15 06 136 POST 1st July  301 16 15
137 POST 1st July  301 17 09 138 POST 1st July  301 18 14 139 POST 1st July  301 19 07 140 POST 1st July  301 20 11
141 POST 1st July  301 21 24 142 POST 1st July  301 22 23 143 POST 1st July  301 23 13 144 POST 1st July  301 24 18
145 POST 2nd July  301 01 05 146 POST 2nd July  301 02 17 147 POST 2nd July  301 03 05 148 POST 2nd July  301 04 11
149 POST 2nd July  301 05 07 150 POST 2nd July  301 06 16 151 POST 2nd July  301 07 02 152 POST 2nd July  301 08 04
153 POST 2nd July  301 09 12 154 POST 2nd July  301 10 14 155 POST 2nd July  301 11 23 156 POST 2nd July  301 12 02
157 POST 2nd July  301 13 05 158 POST 2nd July  301 14 18 159 POST 2nd July  301 15 01 160 POST 2nd July  301 16 05
161 POST 2nd July  301 17 06 162 POST 2nd July  301 18 23 163 POST 2nd July  301 19 14 164 POST 2nd July  301 20 11
165 POST 2nd July  301 21 23 166 POST 2nd July  301 22 05 167 POST 2nd July  301 23 06 168 POST 2nd July  301 24 13
;;;;
run;

proc sort data=move;
  by http date status primarykey;
run;

data threesum;
  set move;
  by http date status;
  lag1 = lag1(pings);
  lag2 = lag2(pings);
  if first.status then n = 1; else n + 1;
  if n >= 3 then roll3 = pings + lag1 + lag2;
  else roll3 = .;
  keep primarykey http date status pings roll3;
run;

proc sort data=threesum;
  by primarykey;
run;

proc print data=threesum(obs=12) width=min;
  title 'WORKX.THREESUM - three-hour moving sum (first 12)';
run;
