<!-- add by liuxiao 2008-01-16 -->
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html>
<head>
<title>IPTV</title>
<meta http-equiv=pragma content=no-cache>
<meta http-equiv=cache-control content="no-cache, must-revalidate">
<meta http-equiv=content-type content="text/html; charset=gbk">
<meta http-equiv=content-script-type content=text/javascript>
<style type=text/css>
@import url(/style/default.css);
</style>
<script language="javascript" src="common.js"></script>
<SCRIPT language="javascript" type="text/javascript">
var links = new Array();
links.push(new it_nr("0", new it("servName", "1_TR069_INTERNET_R_VID_140"), new it("vlanId", 0)));

var reservedVlanA = [0, 1, 4002, 4001, 4003, 4000, 4005, 4095, 4009];
var otherVlanStart = 4012;
var otherVlanEnd = 4030;
var alertVlanStr = "0, 1, 4002, 4001, 4003, 4000, 4005, 4012 ~ 4030, 4095";

var index =-1;
/********************************************************************
**          on document load
********************************************************************/
function getmsg(id)
{
	var str=new Array();
	str[0]=new Array(101,"NULL");
	str[1]=new Array(102,"Error,Integer");
	str[2]=new Array(103,"Reserved VLAN ID:"+alertVlanStr+". Please Retry.");
	str[3]=new Array(104,"Valid Range : 1 - 4094. Please Retry.");
	return getMsgFormArray(str,arguments)
}

function getMsgFormArray(str,arg){
	var errid=0;
	var min =0;
	var max=0;
	var param=-1;
	var msg="";
	var num=arg.length;
	if(num==1){
		errid=arg[0];
	}else if(num==3){
		errid=arg[0];
		min =arg[1];
		max=arg[2];
	}else if(num==2){
		errid=arg[0];
		param=arg[1];
	}else return null;
	for(var i=0;i<str.length;i++){
		if(typeof(str[i])=="undefined"){
			alert("Init array error ,i = "+i);
			return null;
		}if(errid==str[i][0]){
			if(min ==max&&min ==0){
				if(param==-1){
					msg=str[i][1];
				}else {
					msg=str[i][1]+param+str[i+1][1];
				}
			}else 
				msg=str[i][1]+min +"~"+max+str[i+1][1];
			return msg;
		}
	}
	return null;
}

function getObj(id)
{
	return(document.getElementById(id));
}

function setValue(id,value)
{
	document.getElementById(id).value=value;
}

function getValue(id)
{
	return(document.getElementById(id).value);
}


function getImage(src,strmethod,id)
{
	return ("<image id=\""+id+"\" onclick=\""+ strmethod +"\" src=\"image/edit.gif\">");
}


function on_init()
{
	if(lstrc.rows){while(lstrc.rows.length > 1) lstrc.deleteRow(1);}
	for(var i = 0; i < links.length; i++)
	{
		var row = lstrc.insertRow(i + 1);

		row.nowrap = true;
		row.vAlign = "top";
		row.align = "center";

		var cell = row.insertCell(0);
		cell.innerHTML = links[i].servName;
		cell = row.insertCell(1);
		if(links[i].vlanId == 0)
			cell.innerHTML = "";
		else
			cell.innerHTML = links[i].vlanId;
		cell = row.insertCell(2);
		cell.innerHTML = getImage("image/edit.gif","Modify("+i+")","Btn_Modify"+i);		
	}
}

function jslSetValue(src,dst)
{
	var ss=document.getElementById(dst).value;
	document.getElementById(src).value=ss;
}
function setValue(id,value)
{
	document.getElementById(id).value=value;
}
function jslDisable(id)
{
	var i;
	var num=jslDisable.arguments.length;
	if(num==0)
		return;
	for(i=0;i<num;i++){
		document.getElementById(arguments[i]).disabled=true;
	}
}

function jslEnable(id)
{
	var i=0;
	var num=jslEnable.arguments.length;
	if(num==0)
		return;
	for(i=0;i<num;i++)
		document.getElementById(arguments[i]).disabled=false;
}

function Modify(i)
{
	getObj("modify").style.display="";
	document.getElementById("back").style.display="";
	jslEnable("Frm_mcast_vlan");
	ModifyGetValue(i);
	setValue("if_index", i);
	setValue("WanName", links[i].servName);
	index=i;
}

function back2add()
{
	/*mean user cancel modify, refresh web page again!*/	
	jslDisable("modify","back");
	for(var i=0;i<links.length;i++){
		jslDisable("Btn_Modify"+i);
	}
	setValue("if_index", -1);
	setValue("mVlan",-1);
	getObj("mcast_vmap").submit();
}

function checkNull(value)
{
	if(value==""||value==null)
		return false;
	else 
		return true;
}

function checkInteger(str){
	if(str.charAt(0)=='-')
		str=str.substr(1);
	if(str.match("^[0-9]+\$"))
		return true;
	return false;
}


function checkIntegerRange(value,minValue, maxValue)
{
	var num = reservedVlanA.length;
	if(checkNull(value)==false){
		return -1;
	}
	if(checkInteger(value)!=true)
		return -2;
	
	for(var i = 0; i<num; i++){
		if(value == reservedVlanA[i])
			return -3;
	}
	if(sji_checkdigitrange(value, 1, 4094) == false)
		return -4;
	if(sji_checkdigitrange(value, otherVlanStart, otherVlanEnd) == true)
		return -3;
	
	return true;
}

function Check_IntegerRange(value,Frm,Fnt)
{
	var msg;
	var tem=checkIntegerRange(value);
	if(tem==-1){
		//delete mVid!!
		//msg=getmsg(101);
		//alert(msg);
		//getObj(Frm).focus();
		return true;
	}else if(tem==-2){
		msg=getmsg(102);
		alert(msg);
		getObj(Frm).focus();
		return false;
	}else if(tem==-3){
		msg=getmsg(103);
		alert(msg);
		getObj(Frm).focus();
		return false;
	}else if(tem==-4){
		msg=getmsg(104);
		alert(msg);
		getObj(Frm).focus();
		return false;
	}
	return true;
}

function pageCheckValue()
{
	var IgmpVlan=getValue("Frm_mcast_vlan");
	if(IgmpVlan!=""){
		if(Check_IntegerRange(IgmpVlan,"Frm_mcast_vlan","Fnt_mcast_vlan")!=true){
			return false;
		}
	}else{
		//delete mVid!!!!
		//alert(getmsg(101));
		
		//return false;		
	}
	return true;
}

function RmZero(str)
{
	while(str.indexOf("0")==0&&str.length>1){
		str=str.substr(1);
	}
	return str;
}
function ReSetValueRmZero(ID){
	var num=ReSetValueRmZero.arguments.length;
	var obj;
	if(num==0)
		return;
	for(i=0;i<num;i++){
		obj=document.getElementById(arguments[i]);
		if(obj!=null &&obj.value!=null &&obj.value!=""){
			if(obj.value.length>10){
				return false;
			}
			obj.value=RmZero(obj.value);
		}
	}
}

function pageSetValue()
{
	var vlan;
	if((getValue("Frm_mcast_vlan")!="")&&(getValue("Frm_mcast_vlan")!=null )){
		vlan = getValue("Frm_mcast_vlan");
		setValue("mVlan",vlan);
	}
	else{
		//delete mVid!!!!
		setValue("mVlan",0);
	}
}

function ModifyGetValue(i)
{

}

function ModifyApply()
{
	ReSetValueRmZero("Frm_mcast_vlan");
	if(pageCheckValue()==true){
		pageSetValue();
		return true;
	}else{
		pageSetValue();
		return false;
	}
	return false;
}


</SCRIPT>

</head>
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<form id="mcast_vmap" action=/boaform/admin/formMcastVlanMapping method=POST name=mcast_vmap>	
		<table id="mcast_table" class=table width="480px" border="0">
		<tr>
		<td id="Fnt_mcast_vlanA" class="td1"><b>Multicast VLAN</b></td>
		<td class="td2"><input name="Frm_mcast_vlan" id="Frm_mcast_vlan" type="text" class="inputId"  disabled="true" value="" size="15" /></td>
		</tr>
		<tr>
		<td class="td1"></td>
		<td  class="td2">
		<input type="submit" class="button2" value="Modify" id="modify" style="display:none" onclick="return ModifyApply();" />
		<input name="back" type="button" id="back" value="Cancel"  class="button2" onclick="back2add()" style="display:none"/>
		</td>
		</tr>		
		<div align="left" style="padding-left:20px;"><br>
			<table class="flat" id="lstrc" border="1" cellpadding="1" cellspacing="1" width="90%">
				<tr class="hdb" align="center" nowrap>
					<td width="200">Interface</td>
					<td width="100">Multicast VLAN</td>
					<td width="100">Change</td>
				</tr>
			</table>
		</div>
		<input type='hidden' name=if_index ID=if_index value=''>		
		<input type='hidden' name=mVlan ID=mVlan value=''>
		<input type='hidden' name=WanName ID=WanName value=''>
		<input type="hidden" name="submit-url" value="/app_iptv_en.asp">		
		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	</blockquote>
</body>
</html>
