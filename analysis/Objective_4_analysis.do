/*==============================================================================
DO FILE NAME:			PF_WP2_obj1_Jul26
PROJECT:				Pharmacy First WP2
AUTHOR:					A Taylor							
DESCRIPTION OF FILE:	analysis for Objective 3
DATASETS USED:			output/pf_consultations_by_month.csv
OUTPUT: 		    	logfiles, printed to folder $Logdir
					
==============================================================================*/

*Set and display filepaths
global projectdir `c(pwd)'
di "$projectdir"

/*
capture mkdir "$projectdir/output/data"
capture mkdir "$projectdir/output/tables"
capture mkdir "$projectdir/output/figures"
*/

*Set and display log filepaths - logdir is set but not used
global logdir "$projectdir/logs"
di "$logdir"

*Close any log file
cap log close
*Open a log file
log using "output/PF_WP2_P2_obj4_totals.log", replace


*Load data for obj4 analysis, and save a copy dta
cd "$projectdir"
import delimited "output/dataset_patients_obj4_numerator.csv", clear

*save "output/PF WP2 P2 obj4 dummy patient raw data updates Nov26.dta", replace

tostring index_date, replace
generate index_date_stata = date(index_date, "YMD")
*generate index_date_stata = date(index_date, "DMY")
format index_date_stata %td




gen index_date2 = index_date_stata
format index_date2 %tdmon_yy

gen age_group=""
replace age_group= "0 to 19" if age>=0 & age<=19 
replace age_group= "20 to 39" if age>=20 & age<=39 
replace age_group= "40 to 59" if age>=40 & age<=59 
replace age_group= "60 to 79" if age>=60 & age<=79 
replace age_group= "80 and over" if age>=80

set linesize 255

replace inc_pt_otitis_media="1" if inc_pt_otitis_media=="T"
replace inc_pt_otitis_media="0" if inc_pt_otitis_media=="F"

replace inc_pt_sinusitis="1" if inc_pt_sinusitis =="T"
replace inc_pt_sinusitis="0" if inc_pt_sinusitis =="F"

replace inc_pt_sore_throat="1" if inc_pt_sore_throat =="T"
replace inc_pt_sore_throat="0" if inc_pt_sore_throat =="F"

replace inc_pt_insect_bites="1" if inc_pt_insect_bites =="T"
replace inc_pt_insect_bites="0" if inc_pt_insect_bites =="F"

replace inc_pt_shingles="1" if inc_pt_shingles =="T"
replace inc_pt_shingles="0" if inc_pt_shingles =="F"

replace inc_pt_impetigo="1" if inc_pt_impetigo =="T"
replace inc_pt_impetigo="0" if inc_pt_impetigo =="F"

replace inc_pt_uuti="1" if inc_pt_uuti =="T"
replace inc_pt_uuti="0" if inc_pt_uuti =="F"

replace inc_pt_all_eligible="1" if inc_pt_all_eligible =="T"
replace inc_pt_all_eligible="0" if inc_pt_all_eligible =="F"

destring inc_pt_otitis_media inc_pt_sinusitis inc_pt_sore_throat inc_pt_insect_bites inc_pt_shingles inc_pt_impetigo inc_pt_uuti inc_pt_all_eligible, replace    

rename ae_attendance_count ae_attendance
rename ae_uti_primary_count  ae_uti_primary
rename ae_sinusitis_primary_count ae_sinusitis_primary
rename ae_ibite_primary_count ae_ibite_primary 
rename ae_otitismedia_primary_count ae_otitismedia_primary
rename ae_sorethroat_primary_count ae_sorethroat_primary
rename ae_shingles_primary_count ae_shingles_primary
rename ae_impetigo_primary_count ae_impetigo_primary
rename ae_ibite_strict_primary_count ae_ibite_strict_primary
drop  ae_ibite_all_primary_count 
drop ae_cellulitis_only_primary_count 
drop ae_ibite_strict_or_all_primary_c 
rename ae_lbp_primary_count ae_lbp_primary


rename has_ae_uti_non_primary ae_uti_non_primary 
rename has_ae_sinusitis_non_primary ae_sinusitis_non_primary 
rename has_ae_ibite_non_primary ae_ibite_non_primary 
rename has_ae_otitismedia_non_primary ae_otitismedia_non_primary 
rename has_ae_sorethroat_non_primary ae_sorethroat_non_primary 
rename has_ae_shingles_non_primary ae_shingles_non_primary 
rename has_ae_impetigo_non_primary ae_impetigo_non_primary 
rename has_ae_ibite_strict_non_primary ae_ibite_strict_non_primary 
rename has_ae_lbp_non_primary ae_lbp_non_primary 
drop has_ae_ibite_all_non_primary has_ae_cellulitis_only_non_prima has_ae_ibite_strict_or_all_non_p



replace ae_uti_non_primary="1" if ae_uti_non_primary=="T"
replace ae_uti_non_primary="0" if ae_uti_non_primary=="F"

replace ae_sinusitis_non_primary="1" if ae_sinusitis_non_primary=="T"
replace ae_sinusitis_non_primary="0" if ae_sinusitis_non_primary=="F"

replace ae_ibite_non_primary="1" if ae_ibite_non_primary=="T"
replace ae_ibite_non_primary="0" if ae_ibite_non_primary=="F"

replace ae_ibite_non_primary="1" if ae_ibite_non_primary=="T"
replace ae_ibite_non_primary="0" if ae_ibite_non_primary=="F"

replace ae_otitismedia_non_primary="1" if ae_otitismedia_non_primary=="T"
replace ae_otitismedia_non_primary="0" if ae_otitismedia_non_primary=="F"

replace ae_sorethroat_non_primary="1" if ae_sorethroat_non_primary=="T"
replace ae_sorethroat_non_primary="0" if ae_sorethroat_non_primary=="F"

replace ae_shingles_non_primary="1" if ae_shingles_non_primary=="T"
replace ae_shingles_non_primary="0" if ae_shingles_non_primary=="F"

replace ae_impetigo_non_primary="1" if ae_impetigo_non_primary=="T"
replace ae_impetigo_non_primary="0" if ae_impetigo_non_primary=="F"

replace ae_ibite_strict_non_primary="1" if ae_ibite_strict_non_primary=="T"
replace ae_ibite_strict_non_primary="0" if ae_ibite_strict_non_primary=="F"

replace ae_lbp_non_primary="1" if ae_lbp_non_primary=="T"
replace ae_lbp_non_primary="0" if ae_lbp_non_primary=="F"

destring ae_sinusitis_non_primary ae_ibite_non_primary ae_otitismedia_non_primary ae_sorethroat_non_primary ae_shingles_non_primary ae_impetigo_non_primary ae_ibite_strict_non_primary ae_lbp_non_primary ae_uti_non_primary, replace

*create variable for all PF conditions added together (consultation level)
gen num_ae_cons_all_primary=ae_uti_primary +ae_sinusitis_primary +ae_otitismedia_primary +ae_sorethroat_primary+ae_shingles_primary +ae_impetigo_primary +ae_ibite_strict_primary 

gen num_ae_cons_all_non_primary=ae_uti_non_primary +ae_sinusitis_non_primary +ae_otitismedia_non_primary +ae_sorethroat_non_primary +ae_shingles_non_primary +ae_impetigo_non_primary +ae_ibite_strict_non_primary 
set more off


preserve

contract num_ae_cons_all_primary, freq(count) percent(percentage) nomiss
export delimited using "output/ae_primary_cons_general obj4.csv", replace

restore

preserve

contract num_ae_cons_all_non_primary, freq(count) percent(percentage) nomiss
export delimited using "output/ae_non_primary_cons_general obj4.csv", replace

restore


*group ethnicity
*White=Other White	10, White British	12, White Irish	13
*Mixed=Other Mixed	8, White and African	14, White and Asian	15, White and Caribbean	16
*Asian or Asian British=Bangladeshi	3, Indian	6, Other South Asian	9, Pakistani	11
*-Black or Black British=African	1, Caribbean	4, Other Black	7
*Chinese or Other Ethnic Groups=All other ethnic groups	2, Chinese	5
* missing=Missing	-1

gen ethnicity2 = ""

replace ethnicity2 = "white"   if inlist(ethnicity, 10, 12, 13)
replace ethnicity2 = "mixed"   if inlist(ethnicity, 8, 14, 15, 16)
replace ethnicity2 = "asian"   if inlist(ethnicity, 3, 6, 9, 11)
replace ethnicity2 = "black"   if inlist(ethnicity, 1, 4, 7)
replace ethnicity2 = "chinese" if inlist(ethnicity, 2, 5)
replace ethnicity2 = "missing" if ethnicity == -1

********
*Primary outcome
*********
*log using "output/PF_WP2_P2_obj1_totals.log", text replace

**********************************************************
***One-way comparison: total PF consultations by...
**********************************************************


*------------------------------------------------------------
* PF consultations by condition
*------------------------------------------------------------
preserve

* Exclude the overall total variable from reshape
*rename num_PF_GP_cons_all total_gp_pf_cons
gen long row_id = _n

*condition (row)
* Convert condition-specific variables from wide to long
reshape long ae_, i(row_id) j(condition) string
rename ae_ num_ae_visits

statsby sum=r(sum), by(condition) clear: summarize num_ae_visits

export delimited using "output/oneway_date_condition_obj4.csv",replace

restore

*------------------------------------------------------------
* Total PF consultations by date
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(index_date_stata) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(index_date_stata)
format index_date_stata %tdDD/NN/CCYY
*format index_date_stata %tdCCYY/NN/DD
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/oneway_date_primary_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by region
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(region) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(region)
export delimited using "output/oneway_primary_region_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by STP
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(stp) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(stp)
export delimited using "output/oneway_primary_stp.csv_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by age group
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(age_group) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(age_group)
export delimited using "output/oneway_primary_age_group_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by sex
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(sex) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(sex)
export delimited using "output/oneway_primary_sex_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by ethnicity
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(ethnicity) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(ethnicity)
export delimited using "output/oneway_primary_ethnicity_obj4.csv", replace

restore

preserve

*statsby sum=r(sum), by(ethnicity2) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(ethnicity2)
export delimited using "output/oneway_primary_ethnicity2_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by IMD
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(imd) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_primary, by(imd)
export delimited using "output/oneway_primary_imd_obj4.csv", replace

restore

********
*non-Primary outcome
*********


**********************************************************
***One-way comparison: total PF consultations by...
**********************************************************

*------------------------------------------------------------
* Total PF consultations by date
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(index_date_stata) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(index_date_stata)
format index_date_stata %tdDD/NN/CCYY
*format index_date_stata %tdCCYY/NN/DD
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/oneway_date_non_primary_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by region
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(region) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(region)
export delimited using "output/oneway_non_primary_region_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by STP
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(stp) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(stp)
export delimited using "output/oneway_non_primary_stp.csv_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by age group
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(age_group) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(age_group)
export delimited using "output/oneway_non_primary_age_group_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by sex
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(sex) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(sex)
export delimited using "output/oneway_non_primary_sex_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by ethnicity
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(ethnicity) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(ethnicity)
export delimited using "output/oneway_non_primary_ethnicity_obj4.csv", replace

restore

preserve

*statsby sum=r(sum), by(ethnicity2) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(ethnicity2)
export delimited using "output/oneway_non_primary_ethnicity2_obj4.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by IMD
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(imd) clear: summarize num_pf_cons_all
collapse (sum) sum=num_ae_cons_all_non_primary, by(imd)
export delimited using "output/oneway_non_primary_imd_obj4.csv", replace

restore

**********************************************************
***Two way comparisons : number of PF consultations by condition and by...
**********************************************************
preserve

gen long row_id = _n

* Includes num_pf_cons_all as condition = "all"
reshape long ae_, i(row_id) j(condition) string
rename ae_ num_ae_visits

* Save reshaped data temporarily
tempfile reshaped
save `reshaped'

restore


*------------------------------------------------------------
* Date × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(index_date_stata condition)
*statsby sum=r(sum), by(index_date_stata condition) clear: summarize num_pf_cons
reshape wide sum, i(index_date_stata) j(condition) string
format index_date_stata %tdDD/NN/CCYY
*format index_date_stata %tdCCYY/NN/DD
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/twoway_date_primary_condition_obj4.csv", replace

use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(index_date_stata condition)
*statsby sum=r(sum), by(index_date_stata condition) clear: summarize num_pf_cons
reshape wide sum, i(index_date_stata) j(condition) string
format index_date_stata %tdDD/NN/CCYY
*format index_date_stata %tdCCYY/NN/DD
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/twoway_date_non_primary_condition_obj4.csv", replace
*------------------------------------------------------------
* Region × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(region condition)
*statsby sum=r(sum), by(region condition) clear: summarize num_pf_cons
reshape wide sum, i(region) j(condition) string
export delimited using "output/twoway_region_primary_condition_obj4.csv", replace

use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(region condition)
*statsby sum=r(sum), by(region condition) clear: summarize num_pf_cons
reshape wide sum, i(region) j(condition) string
export delimited using "output/twoway_region_non_primary_condition_obj4.csv", replace
*------------------------------------------------------------
* STP × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(region condition)
*statsby sum=r(sum), by(region condition) clear: summarize num_pf_cons
reshape wide sum, i(region) j(condition) string
export delimited using "output/twoway_stp_primary_condition_obj4.csv", replace


use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(region condition)
*statsby sum=r(sum), by(region condition) clear: summarize num_pf_cons
reshape wide sum, i(region) j(condition) string
export delimited using "output/twoway_stp_non_primary_condition_obj4.csv", replace
*------------------------------------------------------------
* Age group × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(age_group condition)
*statsby sum=r(sum), by(age_group condition) clear: summarize num_pf_cons
reshape wide sum, i(age_group) j(condition) string
export delimited using "output/twoway_age_group_non_primary_condition_obj4.csv", replace

use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(age_group condition)
*statsby sum=r(sum), by(age_group condition) clear: summarize num_pf_cons
reshape wide sum, i(age_group) j(condition) string
export delimited using "output/twoway_age_group_primary_condition_obj4.csv", replace


*------------------------------------------------------------
* Sex × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(sex condition)
*statsby sum=r(sum), by(sex condition) clear: summarize num_pf_cons
reshape wide sum, i(sex) j(condition) string

export delimited using "output/twoway_sex_primary_condition_obj4.csv", replace

use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(sex condition)
*statsby sum=r(sum), by(sex condition) clear: summarize num_pf_cons
reshape wide sum, i(sex) j(condition) string

export delimited using "output/twoway_sex_non_primary_condition_obj4.csv", replace


*------------------------------------------------------------
* Ethnicity × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(ethnicity condition)
*statsby sum=r(sum), by(ethnicity condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity) j(condition) string

export delimited using "output/twoway_ethnicity_primary_condition_obj4.csv", replace

use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(ethnicity2 condition)
*statsby sum=r(sum), by(ethnicity2 condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity2) j(condition) string

export delimited using "output/twoway_ethnicity2_primary_condition_obj4.csv"

use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(ethnicity condition)
*statsby sum=r(sum), by(ethnicity condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity) j(condition) string

export delimited using "output/twoway_ethnicity_non_primary_condition_obj4.csv", replace

use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(ethnicity2 condition)
*statsby sum=r(sum), by(ethnicity2 condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity2) j(condition) string

export delimited using "output/twoway_ethnicity2_non_primary_condition_obj4.csv"

*------------------------------------------------------------
* IMD × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_primary, by(imd condition)
*statsby sum=r(sum), by(imd condition) clear: summarize num_pf_cons
reshape wide sum, i(imd) j(condition) string

export delimited using "output/twoway_imd_primary_condition_obj4.csv", replace


use `reshaped', clear
collapse (sum) sum=num_ae_cons_all_non_primary, by(imd condition)
*statsby sum=r(sum), by(imd condition) clear: summarize num_pf_cons
reshape wide sum, i(imd) j(condition) string

export delimited using "output/twoway_imd_non_primary_condition_obj4.csv", replace


**********************************************************
*** Three-way comparisons:Consultation counts by condition, date and subgroup
**********************************************************

*------------------------------------------------------------
* Condition × date × region
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata region) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_primary, by(condition index_date_stata region)
format index_date_stata %tdCCYY-NN-DD

*replace region="North_West" if region=="North West"
*replace region="North_West" if region=="North West"
*replace region="South _East" if region=="South East"
*replace region="South _West" if region=="South West"
*replace region="West_Midlands" if region=="West Midlands"
*replace region="Yorkshire_and_The_Humber" if region=="Yorkshire and The Humber"
*encode region, generate(region_num)
*drop region
reshape wide sum, i(index_date_stata region) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_region_primary_obj4.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata region) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_non_primary, by(condition index_date_stata region)
format index_date_stata %tdCCYY-NN-DD

*replace region="North_West" if region=="North West"
*replace region="North_West" if region=="North West"
*replace region="South _East" if region=="South East"
*replace region="South _West" if region=="South West"
*replace region="West_Midlands" if region=="West Midlands"
*replace region="Yorkshire_and_The_Humber" if region=="Yorkshire and The Humber"
*encode region, generate(region_num)
*drop region
reshape wide sum, i(index_date_stata region) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_region_non_primary_obj4.csv", replace


*------------------------------------------------------------
* Condition × date × STP
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata stp) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_primary, by(condition index_date_stata stp)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(stp index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_stp_primary_obj4.csv", replace


use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata stp) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_non_primary, by(condition index_date_stata stp)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(stp index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_stp_non_primary_obj4.csv", replace


*------------------------------------------------------------
* Condition × date × age group
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata age_group) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_primary, by(condition index_date_stata age_group)
format index_date_stata %tdCCYY-NN-DD
*encode age_group, generate(age_group_num)
*drop age_group
reshape wide sum, i(age_group index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_age_group_primary_obj4.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata age_group) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_non_primary, by(condition index_date_stata age_group)
format index_date_stata %tdCCYY-NN-DD
*encode age_group, generate(age_group_num)
*drop age_group
reshape wide sum, i(age_group index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_age_group_non_primary_obj4.csv", replace

*------------------------------------------------------------
* Condition × date × sex
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata sex) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_primary, by(condition index_date_stata sex)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(sex index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_sex_primary_obj4.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata sex) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_non_primary, by(condition index_date_stata sex)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(sex index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_sex_non_primary_obj4.csv", replace

*------------------------------------------------------------
* Condition × date × ethnicity
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_primary, by(condition index_date_stata ethnicity)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity = subinstr(ethnicity, " ", "_", .)
reshape wide sum, i(ethnicity index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_ethnicity_primary_obj4.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_non_primary, by(condition index_date_stata ethnicity)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity = subinstr(ethnicity, " ", "_", .)
reshape wide sum, i(ethnicity index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_ethnicity_non_primary_obj4.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity2) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_primary, by(condition index_date_stata ethnicity2)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity = subinstr(ethnicity, " ", "_", .)
reshape wide sum, i(ethnicity2 index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_ethnicity2_primary_obj4.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity2) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_non_primary, by(condition index_date_stata ethnicity2)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity = subinstr(ethnicity2, " ", "_", .)
reshape wide sum, i(ethnicity2 index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_ethnicity2_non_primary_obj4.csv", replace
*------------------------------------------------------------
* Condition × date × IMD
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata imd) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_primary, by(condition index_date_stata imd)
format index_date_stata %tdCCYY-NN-DD
*replace imd="5" if imd== "5 (Least Deprived)"
reshape wide sum, i(imd index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_imd_primary_obj4.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata imd) clear: summarize num_pf_cons
collapse (sum) sum=num_ae_cons_all_non_primary, by(condition index_date_stata imd)
format index_date_stata %tdCCYY-NN-DD
*replace imd="5" if imd== "5 (Least Deprived)"
reshape wide sum, i(imd index_date_stata) j(condition) string
*gen date = string(index_date_stata, "%tdCCYY/NN/DD")
gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_imd_non_primary_obj4.csv", replace


*log close


