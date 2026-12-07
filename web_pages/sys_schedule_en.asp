<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--System default template-->
<HTML>
<HEAD>
<TITLE>timely reboot</TITLE>
<META http-equiv=pragma content=no-cache>
<META http-equiv=cache-control content="no-cache, must-revalidate">
<META http-equiv=content-type content="text/html; charset=gbk">
<META http-equiv=content-script-type content=text/javascript>
<!--System common css-->
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<!--System common script-->
<SCRIPT language="javascript" src="common.js"></SCRIPT>
<SCRIPT language="javascript" type="text/javascript">
var cgi = new Object();

var _day = 0;
var _hour = 0;
var _minute = 0;


function setValue(id,value)
{
	document.getElementById(id).value=value;
}
function btnApply()
{
	var week = 0;

	if(document.getElementById("mon").checked)
		week += 0x2;
	if(document.getElementById("tue").checked)
		week += 0x4;
	if(document.getElementById("wen").checked)
		week += 0x8;
	if(document.getElementById("thr").checked)
		week += 0x10;
	if(document.getElementById("fri").checked)
		week += 0x20;
	if(document.getElementById("sat").checked)
		week += 0x40;
	if(document.getElementById("sun").checked)
		week += 0x80;

	setValue("day", week);
	document.form.action.value="set";
	form.submit();
}

function on_init()
{
	var i=0;
	for(i=0; i<24; i++)
		document.form.hour.options.add(new Option(i, i));
	
	document.getElementById("hour").options[_hour].selected = true;
	
	for(i=0; i<60; i++)
		document.form.minute.options.add(new Option(i, i));

	document.getElementById("minute").options[_minute].selected = true;

	if((_day & 0x2) != 0){
		document.getElementById("mon").checked = true;
	}
	if((_day & 0x4) != 0){
		document.getElementById("tue").checked = true;
	}
	if((_day & 0x8) != 0){
		document.getElementById("wen").checked = true;
	}
	if((_day & 0x10) != 0){
		document.getElementById("thr").checked = true;
	}
	if((_day & 0x20) != 0){
		document.getElementById("fri").checked = true;
	}
	if((_day & 0x40) != 0){
		document.getElementById("sat").checked = true;
	}
	if((_day & 0x80) != 0){
		document.getElementById("sun").checked = true;
	}

}

function checkboxOnclick(checkbox)
{
	if ( checkbox.checked == true)
	{
		document.getElementById("mon").checked=false;
		document.getElementById("mon").disabled=true;
		document.getElementById("tue").checked=false;
		document.getElementById("tue").disabled=true;
		document.getElementById("wen").checked=false;
		document.getElementById("wen").disabled=true;
		document.getElementById("thr").checked=false;
		document.getElementById("thr").disabled=true;
		document.getElementById("fri").checked=false;
		document.getElementById("fri").disabled=true;
		document.getElementById("sat").checked=false;
		document.getElementById("sat").disabled=true;
		document.getElementById("sun").checked=false;
		document.getElementById("sun").disabled=true;
		document.getElementById("hour").disabled=true;
		document.getElementById("minute").disabled=true;
	}
	else
	{
		document.getElementById("mon").disabled=false;
		document.getElementById("tue").disabled=false;
		document.getElementById("wen").disabled=false;
		document.getElementById("thr").disabled=false;
		document.getElementById("fri").disabled=false;
		document.getElementById("sat").disabled=false;
		document.getElementById("sun").disabled=false;
		document.getElementById("hour").disabled=false;
		document.getElementById("minute").disabled=false;
	}
}


</SCRIPT>
</HEAD>


<!-------------------------------------------------------------------------------------->
<!--Home Code-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init()">
		<form id="form" action=/boaform/admin/formSysSchedule method=POST name="form">
		<div class="intro_main ">	
			<center><p>This page set HGU timely auto reboot</b></p></center>
			<center><p>Only when you have been synchronized the netword time can you take effect the timely reboot.</p></center><br>
		</div>
		<center>
			<div>
				<table class="flat" border="1" cellpadding="0" cellspacing="0">
				<tr>
					<td width="20%">Current Time</td>
					<td width="80%">&nbsp;Mon Oct 12 23:51:24 GMT 2026</td>
				</tr>
				<tr>
					<td width="20%">Time Status</td>
					<td width="80%">&nbsp;Synchronized</td>
				</tr>
				<tr>
					<td width="20%">Week Day</td>
					<td width="80%">&nbsp;
						<input type="checkbox" id="mon" name="mon" value="1">Mon
						<input type="checkbox" id="tue" name="tue" value="2">Tue
						<input type="checkbox" id="wen" name="wen" value="3">Wen
						<input type="checkbox" id="thr" name="thr" value="4">Thr
						<input type="checkbox" id="fri" name="fri" value="5">Fri
						<input type="checkbox" id="sat" name="sat" value="6">Sat
						<input type="checkbox" id="sun" name="sun" value="7">Sun
					</td>
				</tr>
				<tr>
					<td width="20%">Select Time</td>
					<td width="80%">&nbsp;
					<select id="hour" name="hour">
					</select>
					&nbsp;Hour&nbsp;
					<select id="minute" name="minute">
					</select>
					&nbsp;Minute&nbsp;
					</td>
				</tr>
			</table>
			</center>
			</div>
			<br>
		<div class="btn_ctl">
			<center>
			<input type="button" class="button" value="Save/Apply" onClick="btnApply()">
			<input type="hidden" name="action" value="set">
			<input type="hidden" name="submit-url" value="/sys_schedule_en.asp">
			<input type="hidden" name="day" id="day" value="">
			</center>
		</div>
		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</body>
</html>
