<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>Add QoS</title>
<META http-equiv=pragma content=no-cache>
<META http-equiv=cache-control content="no-cache, must-revalidate">
<META http-equiv=content-type content="text/html; charset=gbk">
<META http-equiv=content-script-type content=text/javascript>
<!--系统公共css-->
<style type=text/css>
@import url(/style/default.css);
</style>
<!--系统公共脚本-->
<script language="javascript" src="common.js"></script>
<script language="javascript" type="text/javascript">
var policy = 1;
var rules = new Array();
var queues = new Array();
totalBandwidth=100000;
qosEnable=0;
policy=0;
queues.push(new it_nr("0",new it("qname","Q1"),new it("prio",1),new it("weight", 40),new it("enable", 0)));
queues.push(new it_nr("1",new it("qname","Q2"),new it("prio",2),new it("weight", 30),new it("enable", 0)));
queues.push(new it_nr("2",new it("qname","Q3"),new it("prio",3),new it("weight", 20),new it("enable", 0)));
queues.push(new it_nr("3",new it("qname","Q4"),new it("prio",4),new it("weight", 10),new it("enable", 0)));
queues.push(new it_nr("4",new it("qname","Q5"),new it("prio",5),new it("weight", 0),new it("enable", 0)));
queues.push(new it_nr("5",new it("qname","Q6"),new it("prio",6),new it("weight", 0),new it("enable", 0)));
queues.push(new it_nr("6",new it("qname","Q7"),new it("prio",7),new it("weight", 0),new it("enable", 0)));
queues.push(new it_nr("7",new it("qname","Q8"),new it("prio",8),new it("weight", 0),new it("enable", 0)));


function queue_display() {
	var hrow=lstrc.rows[0];
	var hcell=hrow.cells[1];
	
	if (document.forms[0].queuepolicy[0].checked)
		hcell.innerHTML = "Priority";
	else
		hcell.innerHTML = "Weight";
	if(lstrc.rows){while(lstrc.rows.length > 1) lstrc.deleteRow(1);}
	for(var i = 0; i < queues.length; i++) {
		var row = lstrc.insertRow(i + 1);
		row.nowrap = true;
		row.vAlign = "center";
		row.align = "center";

		var cell = row.insertCell(0);
		cell.innerHTML = queues[i].qname;
		cell = row.insertCell(1);
		if (document.forms[0].queuepolicy[0].checked)
			cell.innerHTML = queues[i].prio;
		else
			cell.innerHTML = "<input type=\"text\" name=w" + i + " value=" + queues[i].weight + " size=3>";
		cell = row.insertCell(2);
		qcheck= queues[i].enable? " checked":"";
		cell.innerHTML = "<input type=\"checkbox\" name=qen" + i + qcheck + ">";
	}
}

function on_init(){
	with(document.forms[0]){
		if(policy != 0 && policy !=1)
			policy = 0;
		queuepolicy[policy].checked = true;
		qosen[qosEnable].checked = true;
		qosPly.style.display = qosEnable==0 ? "none":"block";
	}
	queue_display();
}

function on_save() {
	with(document.forms[0]) {
		var sbmtstr = "";
		if(queuepolicy[0].checked==true)
			sbmtstr = "policy=0";
		else{ //WRR策略
			sbmtstr = "policy=1";
			var weight=0;
			if(qen0.checked)
				weight+=parseInt(w0.value);
			if(qen1.checked)
				weight+=parseInt(w1.value);
			if(qen2.checked)
				weight+=parseInt(w2.value);				
			if(qen3.checked)
				weight+=parseInt(w3.value);	
			if(qen4.checked)
				weight+=parseInt(w4.value);			
			if(qen5.checked)
				weight+=parseInt(w5.value);			
			if(qen6.checked)
				weight+=parseInt(w6.value);			
			if(qen7.checked)
				weight+=parseInt(w7.value);			
			if(weight!=100){
				alert("WRR Total Weight Should be 100");
				return false;
			}
		}	
		lst.value = sbmtstr;
		submit();
	}	
}

function qosen_click() {
	document.all.qosPly.style.display = document.all.qosen[0].checked ? "none":"block";
}

function qpolicy_click() {
	queue_display();
}

</script>
</head>
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
<blockquote>
	<DIV align="left" style="padding-left:20px; padding-top:5px;">
		<form id="form" action="/boaform/admin/formQosPolicy" method="post">
		  <p><strong>QoS Configuration</strong></p>
		  <table>
		  	<tr>
		  		<td>Enable QoS:</td>
				<td><input type="radio"  name=qosen value=0 onClick=qosen_click();>Disable</td>	
				<td><input type="radio"  name=qosen value=1 onClick=qosen_click();>Enable</td>	
			</tr>
		  </table>
		  <div  id="qosPly"  style="display:none">
		  	<tr>
				<td height="27">Policy Module:</td>
				<td width="200">
						

				</td>
			</tr>
<br>
  <tr><td width="150px">Upstream Bandwidth Limit:</td>  
      <td>
   	<input type="radio" name="enable_force_weight" value=0 checked>Disable&nbsp;&nbsp;
   	<input type="radio" name="enable_force_weight" value=1 >Enable&nbsp;&nbsp;
    </td>
  </tr> 
<br>
  <tr><td width="150px">DSCP/TC Rewrite Enable Switch </td>  
      <td>
   	<input type="radio" name="enable_dscp_remark" value=0 >Disable&nbsp;&nbsp;
   	<input type="radio" name="enable_dscp_remark" value=1 checked>Enable&nbsp;&nbsp;
    </td>
  </tr>
 <br>

  <tr><td width="150px">802.1p Rewrite Mode</td>  
      <td>
   	<input type="radio" name="enable_1p_remark" value=0 >Disable&nbsp;&nbsp;
   	<input type="radio" name="enable_1p_remark" value=1 >Unchange&nbsp;&nbsp;
   	<input type="radio" name="enable_1p_remark" value=2 checked>Rewrite&nbsp;&nbsp;
    </td>
  </tr>

		  <p><strong>QoS Queue Configuration</strong></p>
		  <p>Configure QoS policy in this page. Policy option show current policy.
		  Each Interface gets 4 quque when QoS is Enabled,each queue correspond to a priority,less number means higher proority.
		  If WRR policy is choosen,4 priority array can be setted,default 40:30:20:10.
		  Click "Save/Apply" to save and action configuration.</p>
		  <table>
		  	<tr>
		  		<td>Chose Policy:</td>
				<td><input type="radio"  name="queuepolicy" value="prio" onClick=qpolicy_click();>Absolute Priority Policy</td>	
				<td><input type="radio"  name="queuepolicy" value="wrr" onClick=qpolicy_click();>WRR Policy</td>	
			</tr>
		  </table>
		  <table class="flat" id="lstrc" border="1" cellpadding="0" cellspacing="1" width=30%>
			<tr class="hdb" align="center" nowrap bgcolor="#CCCCCC">
				<td>Queue</td>
				<td>Priority</td>
				<td>Enable</td>
			</tr>
			<!--
			<tr class="hdb" align="center" nowrap bgcolor="#CCCCCC">
				<td>队列</td>
				<td>权重</td>
				<td>启用</td>
			</tr>
			-->
		  </table>
		  </div>
		  <br><br>
		  <input type="button" class="button" value="Save/Apply" onClick="on_save();">
		  <input type="hidden" id="lst" name="lst" value="">
		  <input type="hidden" name="submit-url" value="/net_qos_imq_policy_en.asp">
		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	</DIV>
</blockquote>
</body>

</html>
