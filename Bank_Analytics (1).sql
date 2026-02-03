SELECT * FROM project1.finance_1;

use project1;

# Year wise loan amounts stats
# Grade and sub grade wise revol_bal
# Total payment for varified status Vs Total payments for non-varified status
# State wise laast_credit_pull_d wise loan status
# Home ownership Vs last payment date stats

# # Year wise loan amounts stats
Select  year(issue_D) as year_of_issue_d, sum(loan_amnt) as total_loan_amount
from finance_1 group by year_of_issue_d
order by  year_of_issue_d ;

#  Grade and sub grade wise revol_bal
 Select grade, sub_grade , sum(revol_bal) as total_revol_bal
 from finance_1 inner join finance_2
 on(finance_1.id = finance_2.id)
 group by grade, sub_grade
 order by grade, sub_grade;
 
 # Total payment for varified status Vs Total payments for non-varified status

 Select verification_status, sum(total_pymnt) as total_pymnt
 From finance_1 inner join finance_2
 on(finance_1.id = finance_2.id)
 group by verification_status;

 # State wise laast_credit_pull_d wise loan status
 Select addr_state,  last_credit_pull_d, loan_status
 from finance_1 inner join finance_2
 on(finance_1.id = finance_2.id)
 group by addr_state,  last_credit_pull_d, loan_status
 order by last_credit_pull_d;
 
 # Home ownership Vs last payment date stats
SELECT home_ownership,last_pymnt_d
from finance_1 inner join finance_2
on(finance_1.id = finance_2.id)
GROUP BY home_ownership, last_pymnt_d
ORDER BY home_ownership, last_pymnt_d;
