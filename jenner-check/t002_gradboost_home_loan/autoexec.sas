/* cap input rows for the captured run */
options obs=100;

/* mock HMEQ-shaped training table */
data work.hmeq;
  array jobs[3] $ _temporary_ ('Office' 'Other' 'ProfExe');
  do i=1 to 90;
    BAD=(mod(i,5)=0); LOAN=1000+i*120; MORTDUE=20000+i*300; VALUE=40000+i*500;
    YOJ=mod(i,17); CLAGE=50+mod(i*7,200); CLNO=5+mod(i,25); DEBTINC=20+mod(i*3,25);
    DELINQ=mod(i,4); DEROG=mod(i,3); NINQ=mod(i,5);
    JOB=jobs[mod(i,3)+1]; REASON=ifc(mod(i,2),'HomeImp','DebtCon');
    _PartInd_=mod(i,3)+1; if _PartInd_=1 then _PartInd_=1; else if _PartInd_=2 then _PartInd_=0; else _PartInd_=2;
    output;
  end;
  drop i;
run;
