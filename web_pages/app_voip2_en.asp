<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>Daily Application</TITLE>
<META http-equiv=pragma content=no-cache>
<META http-equiv=cache-control content="no-cache, must-revalidate">
<META http-equiv=content-type content="text/html; charset=gbk">
<META http-equiv=content-script-type content=text/javascript>
<!--系统公共css-->
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<!--系统公共脚本-->
<SCRIPT language="javascript" src="common.js"></SCRIPT>
<SCRIPT language="javascript" type="text/javascript">


/********************************************************************
**          on document load
********************************************************************/
function on_init()
{

}

/********************************************************************
**          on document submit
********************************************************************/
function on_submit() 
{

	if(form.preced1.value=='4' || form.preced2.value=='4')
	{
		;
	}
	else if( (form.preced0.value == form.preced1.value) || (form.preced0.value == form.preced2.value)||
	    (form.preced1.value == form.preced2.value))
	{
			alert("Advanced VOIP Settings Error, Same Setting in Different priority order!");
			return false;
	}
	
	form.submit();
	//submit();
}
</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
	<blockquote>
		<DIV align="left" style="padding-left:20px; padding-top:5px">
			<form id="form" action=/boaform/admin/voip2_e8c_set method=POST>
				<b>SIP</b>
				<table border="0" cellpadding="0" cellspacing="0" width="500">
					<tr>
						<td width="200px">SIP Local Port</td>
						<td width="200px"><input type=text name=sipPort size=10 maxlength=5 value="5060"></td>
					</tr>
					<tr>
						<td>RTP Initial Port</td>
						<td><input type=text name=rtpPort size=10 maxlength=5 value="4000"></td>
					</tr>
					<!--
					<tr>
						<td>SIP DSCP</td>
						<td><select name=sipDscp>"<option>Class 0 (DSCP 0x00)</option><option>Class 1 (DSCP 0x08)</option><option>Class 2 (DSCP 0x10)</option><option selected>Class 3 (DSCP 0x18)</option><option>Class 4 (DSCP 0x20)</option><option>Class 5 (DSCP 0x28)</option><option>Class 6 (DSCP 0x30)</option><option>Class 7 (DSCP 0x38)</option><option>EF (DSCP 0x2e)</option>"</select></td>
					</tr>
					<tr>
						<td>RTP DSCP</td>
						<td><select name=rtpDscp>"<option>Class 0 (DSCP 0x00)</option><option>Class 1 (DSCP 0x08)</option><option>Class 2 (DSCP 0x10)</option><option>Class 3 (DSCP 0x18)</option><option>Class 4 (DSCP 0x20)</option><option>Class 5 (DSCP 0x28)</option><option>Class 6 (DSCP 0x30)</option><option>Class 7 (DSCP 0x38)</option><option selected>EF (DSCP 0x2e)</option>"</select></td>
					</tr>
					-->
					<!--Added by Yeheng.Deng on  2017-08-24  for  BUG#0002961 -->
					<tr>
						<td>packetTime</td>
						<td><input type=text name=packetTime size=10 maxlength=5 value="20"></td>
					</tr>
					<!--End of BUG #0002961 -->
					<tr>
						<td>Twice Dail Mode</td>
						<td><select name=dtmfMode onchange="dtmfMode_change()">"<option>RFC2833</option><option>SIP INFO</option><option selected>Inband</option><option>DTMF_delete</option>"</select>
						</td>
					</tr>
					<!--Added by Yeheng.Deng on  2017-12  for  BUG#000xxxx -->
					<tr>
						<td>The Value of PayLoad(RFC2833 Mode)</td>
						<td><input type=text name=rfc2833_payload size=10 maxlength=5 value="96"></td>
					</tr>
					<!--End of BUG #000xxxx -->
				</table>
				<br>
				
				<b>Advanced VOIP Settings<br>
				<table border="0" cellpadding="0" cellspacing="0" width="500">
				<tr>
					<td width="200px">Echo Suppression Settings</td>
					<td width="200px"><input type="checkbox" name="echo_cancellation" value="1" checked></td>
				</tr>
				
				<tr>
					<td>VAD</td>
					<td><input type=checkbox name=useVad size=20 ></td>
				</tr>
				<tr>
					<td>T.38</td>
					<td><input type=checkbox name=useT38 size=20 ></td>
				</tr>
				<!--Added by Yeheng.Deng on  2017-08-24  for  BUG#0002961 -->
				<tr>
					<td>syncphonetime</td>
					<td><input type=checkbox name=syncphonetime size=20 checked></td>
				</tr>
				<!--End of BUG #0002961 -->
				<tr>
					<td>Caller ID Mode</td>
					<td><select name=caller_id ><option>FSK_BELLCORE</option><option selected>FSK_ETSI</option><option>FSK_BT</option><option>FSK_NTT</option><option>DTMF</option></select></td>
				</tr>
				<tr style="">
					<td>Region</td>
					<td><select name=tone_of_country><option>USA</option><option>UK</option><option>AUSTRALIA</option><option>HK</option><option>JAPAN</option><option>SWEDEN</option><option>GERMANY</option><option>FRANCE</option><option>TW</option><option>BELGIUM</option><option>FINLAND</option><option>ITALY</option><option>CHINA</option><option selected>INDIA</option></select></td>
				</tr>
				
				<!--Added by Yeheng.Deng on  2017-09  for  BUG#0003025 -->
				<tr>
					<td>SessionExpireTimer	(sec)</td>
					<td><input name="SessionExpireTimer" size="16" maxlength="32" type="text" style="width:140px" value="3600"></td>
				</tr>
				<!--End of BUG #0003025 -->
				
				<tr>
					<td>Flash Time Setting (ms) [ Space:10, Min:80, Max:2000 ]</td>
					<td><input type=text name=flash_hook_time_min size=4 maxlength=5 value=90 > <  Flash Time  < <input type=text name=flash_hook_time size=4 maxlength=5 value=500 ></td>
				</tr>

				<tr>
					<td>Dial Tone Duration(sec)</td>
					<td><input name="off_hook_alarm" size="16" maxlength="32" type="text" style="width:140px" value="10"></td>
				</tr>
				<tr>
					<td>Short Digit Timer(sec)</td>
					<td><input name="auto_dial" size="16" maxlength="32" type="text" style="width:140px" value="5"></td>
				</tr>
				<tr>
					<td>long Digit Timer(sec)</td>
					<td><input name="InterDigitTimerLong" size="16" maxlength="32" type="text" style="width:140px" value="20"></td>
				</tr>
					<td>Busy tone Duration(sec)</td>
					<td><input name="BusyToneTimer" size="16" maxlength="32" type="text" style="width:140px" value="40"></td>
				</tr>
				<tr>
					<td>Howler tone Duration(sec)</td>
					<td><input name="HangingReminderToneTimer" size="16" maxlength="32" type="text" style="width:140px" value="60"></td>
				</tr>

				<tr>
					<td>Reregister failed and retry interval(sec)</td>
					<td><input name="RegisterRetryInterval" size="16" maxlength="32" type="text" style="width:140px" value="90"></td>
				</tr>

				<!--Added by Yeheng.Deng on  2017-08-24  for  BUG#0002990 -->
				<tr>
					<td>HeartbeatMode</td>
					<td><select name="HeartbeatMode"><option>Auto</option><option selected>Passive Option</option><option>active Register</option><option>active Option</option></select></td>
				</tr>
				<!--End of BUG #0002990 -->				
				<tr>
					<td>HeartBeat Cycle(sec)[0:disable default:60]</td>
					<td><input name="HeartbeatCycle" size="16" maxlength="32" type="text" style="width:140px" value="60"></td>
				</tr>

				<tr>
					<td>NoAnswerTimer  (sec)[0:disable ]</td>
					<td><input name="NoAnswerTimer" size="16" maxlength="32" type="text" style="width:140px" value="60"></td>
				</tr>
				<tr>
					<td>Codec</td><td>Precedence</td>
						<tr><td width=200px>codec priority 1:</td>
<td><select name=preced0>
<option value=0 selected>G711-ulaw<option value=1>G711-alaw<option value=2>G729<option value=3>G722</select></td></tr>
<tr><td width=200px>codec priority 2:</td>
<td><select name=preced1>
<option value=0>G711-ulaw<option value=1 selected>G711-alaw<option value=2>G729<option value=3>G722<option value=4>NULL</select></td></tr>
<tr><td width=200px>codec priority 3:</td>
<td><select name=preced2>
<option value=0>G711-ulaw<option value=1>G711-alaw<option value=2 selected>G729<option value=3>G722<option value=4>NULL</select></td></tr>
<tr><td width=200px>codec priority 4:</td>
<td><select name=preced3>
<option value=0>G711-ulaw<option value=1>G711-alaw<option value=2>G729<option value=3 selected>G722<option value=4>NULL</select></td></tr>

				</tr>

				<tr>
			    	<td width=155>Dial Plan Enable</td>
			    	<td width=170>
			    	<input type="radio" name="digitmap_enable" value=1 checked>on<input type="radio" name="digitmap_enable" value=0 >off
			    	</td>
				</tr>
				
				<!--Added by Yeheng.Deng on  2017-08-24  for  BUG#0002961 -->
				<tr>
			    	<td width=155>Max Match Enable</td>
			    	<td width=170>
			    	<input type="radio" name="maxMatch_enable" value=1 checked>on<input type="radio" name="maxMatch_enable" value=0 >off
			    	</td>
				</tr>
				<!--End of BUG #0002961 -->			
			  	<tr>
			    	<td width=155>Dial Plan</td>

				</tr>
				
				<tr>
					<td ><TEXTAREA COLS=50 ROWS=5 name="dialplan" maxlength=4096>00x.|0[1-9]x.|[1-9]x.|ExxFx.F|FxxF|E54ExxxxxF|ExxExxsxxxxxsx.F|ExxExxExxxxxxxxF|FxxF|EExx|FxxExxF|ExxF|EExxExxxxExxxxxxxxF|FExxExxxxExxxxxxxxF|FF|ExxExxxxF|FExx|ExxEx.F|ExxEx.Ex.F|E98x.|E5s.|F54ExxxxxF</TEXTAREA></td>
				</tr>
				<tr>
					<td> </td>
				</tr>
				
				<tr>
					<td>Line</td> <td>Line 1</td>
				</tr>
				<!--Added by Yeheng.Deng on  2017-08-24  for  BUG#0002961 -->
				<tr>
					<td>Polarity Reversal</td> 
					<td><input type=checkbox name=polarity_reversal_l1 size=20 checked></td>
				</tr>
				<tr>
					<td>Send Gain( dB )</td> 
					<td><input name="send_gain_l1" size="16" maxlength="32" type="text" style="width:140px" value=0></td>
				</tr>
				<tr>
					<td>Recv Gain( dB )</td> 
					<td><input name="recv_gain_l1" size="16" maxlength="32" type="text" style="width:140px" value=0></td>
				</tr>
				<!--End of BUG #0002961 -->	
				<tr>
					<td>
						Call Addition:
					</td>
				</tr>
				<tr>
					<td>Call Waiting</td> 
					<td><input type=checkbox name=call_waiting_l1 size=20 ></td>
				</tr>
				<tr>
					<td>Call Conference</td> 
					<td><input type=checkbox name=call_conference_l1 size=20 ></td>
				</tr>
				<tr>
					<td>HotLine Enable</td> 
					<td><input type=checkbox name=hot_line_enable_l1 size=20 ></td>
				</tr>
				<tr>
					<td>HotLine Timerout</td> 
					<td><input name="hot_line_tm_l1" size="16" maxlength="32" type="text" style="width:140px" value="0"></td>
				</tr>
				<tr>
					<td>Hotline Num</td> 
					<td><input name="hot_line_num_l1" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
				</tr>
				<tr>
					<td>Uncondition Forward</td> 
					<td><input type=checkbox name=uc_forward_enable_l1 size=20 ></td>
				</tr>
				<tr>
					<td>Uncondition Forward Num</td> 
					<td><input name="uc_forward_l1" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
				</tr>
				<tr>
					<td>Busy Forward</td> 
					<td><input type=checkbox name=busy_forward_enable_l1 size=20 ></td>
				</tr>
				<tr>
					<td>Busy Forward Num</td> 
					<td><input name="busy_forward_l1" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
				</tr>
				<tr>
					<td>No Answer Forward</td> 
					<td><input type=checkbox name=na_forward_enable_l1 size=20 ></td>
				</tr>
				<tr>
					<td>No Answer Forward Num</td> 
					<td><input name="na_forward_l1" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
				</tr>
				<tr>
					<td>No Answer Forward Time</td> 
					<td><input name="na_forward_time_l1" size="16" maxlength="32" type="text" style="width:140px" value="0"></td>
				</tr>
				<tr>
					<td>Call Transfer</td> 
					<td><input type=checkbox name=call_trans_enable_l1 size=20 ></td>
				</tr>
				<tr>
					<td>Unattend Transfer(E、F、0~9)</td> 
					<td><input name="unat_call_trans_l1" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
				</tr>
				<tr>
					<td>Attend Transfer(E、F、0~9)</td> 
					<td><input name="at_call_trans_l1" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
				</tr>
				</table>

				<br>	



				<input type="button" class="button" name="btnDown" value="Save/Apply" onClick="on_submit()">
				<input type="hidden" name="submit-url" value="">
				<input type="hidden" name="web_language" value="1">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</DIV>
	</blockquote>
</body>

</html>
