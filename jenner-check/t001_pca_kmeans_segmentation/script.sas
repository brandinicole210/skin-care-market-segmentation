/* Mock respondents standing in for the O:\ survey file: same variable names,
   one 0/1 indicator per answer level, gender missing = female. */
DATA everyone;
do my_id = 1 to 60;
  naturalbeauty_agree_alot=.; naturalbeauty_agree_little=.; naturalbeauty_neither=.; naturalbeauty_disagree_little=.; naturalbeauty_disagree_alot=.;
  localgrown_agree_alot=.; localgrown_agree_little=.; localgrown_neither=.; localgrown_disagree_little=.; localgrown_disagree_alot=.;
  artificial_agree_alot=.; artificial_agree_little=.; artificial_neither=.; artificial_disagree_little=.; artificial_disagree_alot=.;
  nutritional_agree_alot=.; nutritional_agree_little=.; nutritional_neither=.; nutritional_disagree_little=.; nutritional_disagree_alot=.;
  lookyoung_agree_alot=.; lookyoung_agree_little=.; lookyoung_neither=.; lookyoung_disagree_little=.; lookyoung_disagree_alot=.;
  spendwhatever_agree_alot=.; spendwhatever_agree_little=.; spendwhatever_neither=.; spendwhatever_disagree_little=.; spendwhatever_disagree_alot=.;
  attractive_agree_alot=.; attractive_agree_little=.; attractive_neither=.; attractive_disagree_little=.; attractive_disagree_alot=.;
  fashion_agree_alot=.; fashion_agree_little=.; fashion_neither=.; fashion_disagree_little=.; fashion_disagree_alot=.;
  socialmedia_agree_alot=.; socialmedia_agree_little=.; socialmedia_neither=.; socialmedia_disagree_little=.; socialmedia_disagree_alot=.;
  ad_recall_agree_alot=.; ad_recall_agree_little=.; ad_recall_neither=.; ad_recall_disagree_little=.; ad_recall_disagree_alot=.;
  price_agree_alot=.; price_agree_little=.; price_neither=.; price_disagree_little=.; price_disagree_alot=.;
  careful_agree_alot=.; careful_agree_little=.; careful_neither=.; careful_disagree_little=.; careful_disagree_alot=.;
  gender=.; clinique=.; sephora=.; ulta=.; apparel=.; bravo=.; onlineinfo=.; orderonline=.; cigarettes=.; reason_antiage=.;
  k = mod(my_id*7,5); if k=0 then naturalbeauty_agree_alot=1; else if k=1 then naturalbeauty_agree_little=1; else if k=2 then naturalbeauty_neither=1; else if k=3 then naturalbeauty_disagree_little=1; else naturalbeauty_disagree_alot=1;
  k = mod(my_id*3+1,5); if k=0 then localgrown_agree_alot=1; else if k=1 then localgrown_agree_little=1; else if k=2 then localgrown_neither=1; else if k=3 then localgrown_disagree_little=1; else localgrown_disagree_alot=1;
  k = mod(my_id*11+2,5); if k=0 then artificial_agree_alot=1; else if k=1 then artificial_agree_little=1; else if k=2 then artificial_neither=1; else if k=3 then artificial_disagree_little=1; else artificial_disagree_alot=1;
  k = mod(my_id*13+3,5); if k=0 then nutritional_agree_alot=1; else if k=1 then nutritional_agree_little=1; else if k=2 then nutritional_neither=1; else if k=3 then nutritional_disagree_little=1; else nutritional_disagree_alot=1;
  k = mod(my_id*17+1,5); if k=0 then lookyoung_agree_alot=1; else if k=1 then lookyoung_agree_little=1; else if k=2 then lookyoung_neither=1; else if k=3 then lookyoung_disagree_little=1; else lookyoung_disagree_alot=1;
  k = mod(my_id*19+4,5); if k=0 then spendwhatever_agree_alot=1; else if k=1 then spendwhatever_agree_little=1; else if k=2 then spendwhatever_neither=1; else if k=3 then spendwhatever_disagree_little=1; else spendwhatever_disagree_alot=1;
  k = mod(my_id*23+2,5); if k=0 then attractive_agree_alot=1; else if k=1 then attractive_agree_little=1; else if k=2 then attractive_neither=1; else if k=3 then attractive_disagree_little=1; else attractive_disagree_alot=1;
  k = mod(my_id*29+3,5); if k=0 then fashion_agree_alot=1; else if k=1 then fashion_agree_little=1; else if k=2 then fashion_neither=1; else if k=3 then fashion_disagree_little=1; else fashion_disagree_alot=1;
  k = mod(my_id*31+4,5); if k=0 then socialmedia_agree_alot=1; else if k=1 then socialmedia_agree_little=1; else if k=2 then socialmedia_neither=1; else if k=3 then socialmedia_disagree_little=1; else socialmedia_disagree_alot=1;
  k = mod(my_id*37+1,5); if k=0 then ad_recall_agree_alot=1; else if k=1 then ad_recall_agree_little=1; else if k=2 then ad_recall_neither=1; else if k=3 then ad_recall_disagree_little=1; else ad_recall_disagree_alot=1;
  k = mod(my_id*41+2,5); if k=0 then price_agree_alot=1; else if k=1 then price_agree_little=1; else if k=2 then price_neither=1; else if k=3 then price_disagree_little=1; else price_disagree_alot=1;
  k = mod(my_id*43+3,5); if k=0 then careful_agree_alot=1; else if k=1 then careful_agree_little=1; else if k=2 then careful_neither=1; else if k=3 then careful_disagree_little=1; else careful_disagree_alot=1;
  if mod(my_id,4)=0 then clinique=1; if mod(my_id,3)=0 then sephora=1; if mod(my_id,5)<2 then ulta=1;
  if mod(my_id,7)=0 then apparel=1; if mod(my_id,6)<2 then bravo=1; if mod(my_id,2)=0 then onlineinfo=1;
  if mod(my_id,9)<3 then orderonline=1; if mod(my_id,8)=0 then cigarettes=1; if mod(my_id,5)=0 then reason_antiage=1;
  output;
end;
drop k;
run;

/*filter for target population (women)*/
DATA females;
set everyone;
if gender = .;
run;

DATA myvariables;
set females;

if gender = . then gender = 0;
if gender = 1 then gender = 1;
label gender = "Gender";

if clinique = . then clinique = 0;
if clinique = 1 then clinique = 1;
label clinique = "The brand I use most often for moisturizers/creams/lotions is Clinique";

if naturalbeauty_agree_alot = 1 then naturalbeauty = 5; 
if naturalbeauty_agree_little = 1 then naturalbeauty = 4; 
if naturalbeauty_neither = 1 then naturalbeauty = 3; 
if naturalbeauty_disagree_little = 1 then naturalbeauty = 2; 
if naturalbeauty_disagree_alot = 1 then naturalbeauty = 1; 
label naturalbeauty = "When I shop for health and beauty care products, I look for organic/natural items";

if localgrown_agree_alot = 1 then localgrown = 5; 
if localgrown_agree_little = 1 then localgrown = 4; 
if localgrown_neither = 1 then localgrown = 3; 
if localgrown_disagree_little = 1 then localgrown = 2; 
if localgrown_disagree_alot = 1 then localgrown = 1; 
label localgrown = "I make an effort to buy locally grown food";

if artificial_agree_alot = 1 then artificial = 5; 
if artificial_agree_little = 1 then artificial = 4; 
if artificial_neither = 1 then artificial = 3; 
if artificial_disagree_little = 1 then artificial = 2; 
if artificial_disagree_alot = 1 then artificial = 1; 
label artificial = "I prefer foods without artificial additives";

if nutritional_agree_alot = 1 then nutritional = 5; 
if nutritional_agree_little = 1 then nutritional = 4; 
if nutritional_neither = 1 then nutritional = 3; 
if nutritional_disagree_little = 1 then nutritional = 2; 
if nutritional_disagree_alot = 1 then nutritional = 1; 
label nutritional = "Nutritional value is the most important factor in the foods I eat";

if lookyoung_agree_alot = 1 then lookyoung = 5;
if lookyoung_agree_little = 1 then lookyoung = 4;
if lookyoung_neither = 1 then lookyoung = 3;
if lookyoung_disagree_little = 1 then lookyoung = 2;
if lookyoung_disagree_alot = 1 then lookyoung = 1;
label lookyoung = "It is important to keep looking young";

if spendwhatever_agree_alot = 1 then spendwhatever = 5; 
if spendwhatever_agree_little = 1 then spendwhatever = 4; 
if spendwhatever_neither = 1 then spendwhatever = 3; 
if spendwhatever_disagree_little = 1 then spendwhatever = 2; 
if spendwhatever_disagree_alot = 1 then spendwhatever = 1; 
label spendwhatever= "I will spend whatever I have to, to make myself look younger";

if attractive_agree_alot = 1 then attractive = 5; 
if attractive_agree_little = 1 then attractive = 4; 
if attractive_neither = 1 then attractive = 3; 
if attractive_disagree_little = 1 then attractive = 2; 
if attractive_disagree_alot = 1 then attractive = 1; 
label attractive = "It is important to look attractive to others";

if fashion_agree_alot = 1 then fashion = 5; 
if fashion_agree_little = 1 then fashion = 4; 
if fashion_neither = 1 then fashion = 3; 
if fashion_disagree_little = 1 then fashion = 2; 
if fashion_disagree_alot = 1 then fashion = 1; 
label fashion = "I keep up with changes in styles and fashions";

if socialmedia_agree_alot = 1 then socialmedia = 5; 
if socialmedia_agree_little = 1 then socialmedia = 4; 
if socialmedia_neither = 1 then socialmedia = 3; 
if socialmedia_disagree_little = 1 then socialmedia = 2; 
if socialmedia_disagree_alot = 1 then socialmedia = 1; 
label socialmedia = "I like to follow my favorite brands or companies on social media/networking sites";

if ad_recall_agree_alot = 1 then ad_recall = 5; 
if ad_recall_agree_little = 1 then ad_recall = 4; 
if ad_recall_neither = 1 then ad_recall = 3; 
if ad_recall_disagree_little = 1 then ad_recall = 2; 
if ad_recall_disagree_alot = 1 then ad_recall = 1; 
label ad_recall = "I remember advertised products when shopping";

if price_agree_alot = 1 then price = 5; 
if price_agree_little = 1 then price = 4; 
if price_neither = 1 then price = 3; 
if price_disagree_little = 1 then price = 2; 
if price_disagree_alot = 1 then price = 1; 
label price = "Price isn't the most important factor - it is getting exactly what I want";

if careful_agree_alot = 1 then careful = 5; 
if careful_agree_little = 1 then careful = 4; 
if careful_neither = 1 then careful = 3; 
if careful_disagree_little = 1 then careful = 2; 
if careful_disagree_alot = 1 then careful = 1; 
label careful = "I'm careful with money";

if sephora = . then sephora = 0;
if sephora = 1 then sephora = 1;
label sephora = "I've shopped at Sephora in the last 30 days";

if ulta = . then ulta = 0;
if ulta = 1 then ulta = 1;
label ulta = "I've shopped at Ulta in the last 30 days";

if apparel = . then apparel = 0;
if apparel = 1 then apparel = 1;
label apparel = "I’ve spent $1000 or more on women’s apparel in the last three months"; 

if bravo = . then bravo = 0;
if bravo = 1 then bravo = 1;
label bravo = "I've viewed Bravo in the last 7 days";

if onlineinfo = . then onlineinfo = 0;
if onlineinfo = 1 then onlineinfo = 1;
label onlineinfo = "I have gathered information online for shopping in the last 30 days";

if orderonline = . then orderonline = 0;
if orderonline = 1 then orderonline = 1;
label orderonline = "I've ordered cosmetics online in the last 3 months"; 

if cigarettes = . then cigarettes = 0;
if cigarettes = 1 then cigarettes = 1;
label cigarettes = "I smoke cigarettes"; 

if reason_antiage = . then reason_antiage = 0;
if reason_antiage = 1 then reason_antiage = 1;
label reason_antiage = "I use facial cleansing/medicated products/toners for anti-aging"; 

/*Format variables*/
PROC FORMAT;
value MorF
	0 = "female"
	1 = "male"; 

value yesno
	0 = "no"
	1 = "yes"; 

value fivescale 
	5 = "agree alot"
	4 = "agree a little"
	3 = "neither agree nor disagree"
	2 = "disagree a little"
	1 = "disagree alot";
run;

/*Frequency Tables*/
PROC FREQ data=myvariables;
format gender MorF.;
tables gender; 

format clinique yesno.;
tables clinique; 

format naturalbeauty localgrown artificial nutritional lookyoung spendwhatever attractive fashion socialmedia ad_recall fivescale.;
tables naturalbeauty localgrown artificial nutritional lookyoung spendwhatever attractive fashion socialmedia ad_recall;

format sephora ulta apparel bravo onlineinfo orderonline cigarettes reason_antiage yesno.;
tables sephora ulta apparel bravo onlineinfo orderonline cigarettes reason_antiage;
run;

/*PCA Factor Analysis*/
PROC FACTOR data = myvariables
maxiter=100
method=principal
mineigen=1
rotate=varimax
scree
score
print
nfactors=8
out = myvariables;
var naturalbeauty localgrown artificial nutritional lookyoung spendwhatever attractive fashion;
run;

data myvariables;
set myvariables;
rename factor1 = allnatural;
rename factor2 = attractiveness;
rename my_id = resp_id;
run;

/*K Means*/
PROC FASTCLUS data = myvariables maxclusters=2;
var allnatural attractiveness socialmedia ad_recall;
run;

PROC FASTCLUS data = myvariables maxclusters=3;
var allnatural attractiveness socialmedia ad_recall;
run;

PROC FASTCLUS data = myvariables maxclusters=4;
var allnatural attractiveness socialmedia ad_recall;
run;

PROC FASTCLUS data = myvariables maxclusters=5;
var allnatural attractiveness socialmedia ad_recall;
run;

PROC FASTCLUS data = myvariables maxclusters=6;
var allnatural attractiveness socialmedia ad_recall;
run;

PROC FASTCLUS data = myvariables maxclusters=7;
var allnatural attractiveness socialmedia ad_recall;
run;

PROC FASTCLUS 
	data=myvariables 
	out = clustermeans
	maxclusters=4;
	var allnatural attractiveness socialmedia ad_recall;
	run;

PROC CONTENTS
	data=clustermeans;
	run;

PROC SORT
	data=clustermeans;
	by cluster;
	run;

PROC MEANS 
	data=clustermeans;
	var clinique sephora ulta apparel bravo onlineinfo orderonline cigarettes reason_antiage;
	by cluster;
	run;

/*Gap Analysis*/
PROC HPCLUS 
	data=myvariables
	maxclusters=6
	noc=abc(b=20 minclusters=2 align=pca criterion=firstpeak);
	score out=mygapcluster;
	input allnatural attractiveness socialmedia ad_recall / level=interval;
	id resp_id allnatural attractiveness socialmedia ad_recall clinique sephora ulta apparel bravo onlineinfo orderonline cigarettes reason_antiage;
	run;

PROC CONTENTS 
	data=mygapcluster;
	run;

PROC SORT 
	data=mygapcluster;
	by _cluster_id_;
	run;

PROC MEANS
	data=mygapcluster;
	by _cluster_id_;
	var clinique sephora ulta apparel bravo onlineinfo orderonline cigarettes reason_antiage;
	run;





