<?xml version="1.0" encoding="UTF-8"?>

<html xsl:version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
      style="min-height: 100%;"
      lang="en">
  <xsl:variable name="subheading" select="/timetable/option/subheading"/>
  <xsl:variable name="titles" select="/timetable/option/@titles = '1'"/>
  <xsl:variable name="gridTimes" select="/timetable/option/@gridTimes = '1'"/>
  <xsl:variable name="timesConditional" select="/timetable/option/@timesConditional = '1'"/>
  <xsl:variable name="combined" select="/timetable/option/@combined = '1'"/>
  <xsl:variable name="totalweeks" select="/timetable/option/@totalweeks = '1'"/>
  <xsl:variable name="showemptydays" select="/timetable/option/@showemptydays = '1'"/>
  <xsl:variable name="dayClass" select="/timetable/option/@dayclass"/>
  <xsl:variable name="termweeks" select="/timetable/option/weeks"/>
  <xsl:variable name="termweek" select="/timetable/option/week"/>
  <xsl:variable name="termdates" select="/timetable/option/dates"/>
  <xsl:variable name="termall" select="/timetable/option/all"/>
  <xsl:variable name="termnotes" select="/timetable/option/notes"/>
  <xsl:variable name="termid" select="/timetable/option/id"/>
  <xsl:variable name="termcustom1" select="/timetable/option/custom1"/>
  <xsl:variable name="termcustom2" select="/timetable/option/custom2"/>
  <xsl:variable name="termcustom3" select="/timetable/option/custom3"/>
  <xsl:variable name="termrb" select="/timetable/option/rb"/>
  <xsl:variable name="termrberr" select="/timetable/option/rberr"/>
  <xsl:variable name="rburl" select="/timetable/option/rburl"/>
  <xsl:variable name="rbsql" select="/timetable/option/rbsql"/>
  <xsl:variable name="rbdb" select="/timetable/option/rbdb"/>
  <xsl:variable name="rbroom" select="/timetable/option/@roomid"/>
	<head>
	  <title><xsl:value-of select="$subheading"/></title>
    <xsl:if test="/timetable/property/*">
      <script language="JavaScript">
      &lt;!--
      function toggle(id, show)
      {
      var detail = document.getElementById(id + 'detail');
      var expand = document.getElementById(id + 'expand');
      var shrink = document.getElementById(id + 'shrink');
      if(detail &amp;&amp; expand &amp;&amp; shrink)
        {
        var disp = show || (detail.style.display == 'none');
        detail.style.display = disp ? 'inline' : 'none';
        expand.style.display = disp ? 'none' : 'inline';
        shrink.style.display = disp ? 'inline' : 'none';
        //if(show) window.location.replace('#' + id);
        }
      }
      function searchOnLoad()
      {
      <xsl:if test="not($combined)">InitialiseWeek();</xsl:if>
      <xsl:if test="$combined">AnchorOnLoad();</xsl:if>
      var url = window.location.href;
      var bits = new Array();
      bits = url.split("#");
      if(bits &amp;&amp; bits[0] &amp;&amp; bits[1] &amp;&amp; bits[1].length > 0)
        toggle(bits[1], 1);
      }
      --&gt;
      </script>
    </xsl:if>
    <script language="JavaScript">
    &lt;!--
    function AnchorOnLoad()
    {
    // FF 7.0.1 workaround
    var hash = window.location.hash;
    if(hash.length == 0)
      hash = parent.location.hash;
    if(hash.length > 0)
      {
      window.location.hash = "";
      window.location.hash = hash;
      }
    }
    --&gt;
    </script>
    <link href="webpub.css" rel="stylesheet" type="text/css"/>
    <link href="ec.css" rel="stylesheet" type="text/css"/>
	</head>

	<body class="timetable">
    <xsl:if test="/timetable/property/*">
      <xsl:attribute name="onLoad">searchOnLoad();</xsl:attribute>
    </xsl:if>
    <xsl:if test="not(/timetable/property/*)">
      <xsl:if test="not($combined)">
        <xsl:attribute name="onLoad">InitialiseWeek();</xsl:attribute>
      </xsl:if>
      <xsl:if test="$combined">
        <xsl:attribute name="onLoad">AnchorOnLoad();</xsl:attribute>
      </xsl:if>
    </xsl:if>
		<a name="top"/>
		<h2><xsl:value-of select="$subheading"/></h2>
		<span class="noprint">
		  <p>
        <xsl:for-each select="/timetable/option/link">
          <a>
            <xsl:attribute name="target">
              <xsl:if test="@target"><xsl:value-of select="@target"/></xsl:if>
              <xsl:if test="not(@target)">_parent</xsl:if>
            </xsl:attribute>
            <xsl:attribute name="class"><xsl:value-of select="@class"/>link</xsl:attribute>
            <xsl:attribute name="href"><xsl:value-of select="@href"/></xsl:attribute>
            <xsl:if test="@image">
              <img width="100"><xsl:attribute name="src"><xsl:value-of select="@href"/></xsl:attribute></img>
            </xsl:if>
            <xsl:if test="not(@image)">
              <xsl:value-of select="."/>
            </xsl:if>
          </a> &#160;
    		</xsl:for-each>
        <xsl:for-each select="/timetable/property">
          <xsl:if test="@title">
            <h3><xsl:value-of select="@title"/></h3>
          </xsl:if>
          <xsl:for-each select="*">
            <xsl:variable name="property" select="name()"/>
            <xsl:variable name="title" select="title"/>
            <a target="_self">
              <xsl:attribute name="href">#<xsl:value-of select="$property"/></xsl:attribute>
              <xsl:attribute name="onclick">toggle('<xsl:value-of select="$property"/>', 1);</xsl:attribute>
              <xsl:value-of select="$title"/>
            </a> &#160;
          </xsl:for-each>
          <xsl:if test="$rbroom">
            <a target="_self">
              <xsl:attribute name="href">javascript:rbr(<xsl:value-of select="$rbroom"/>);</xsl:attribute>
              <xsl:value-of select="$termrb"/>
              <img src="roomreq.gif" border="0">
                <xsl:attribute name="title"><xsl:value-of select="$termrb"/></xsl:attribute>
                <xsl:attribute name="alt"><xsl:value-of select="$termrb"/></xsl:attribute>
                <xsl:attribute name="xonClick">rbr(<xsl:value-of select="$rbroom"/>);</xsl:attribute>
              </img>
            </a>
          </xsl:if>
          <xsl:if test="@title">
            <hr/>
          </xsl:if>
        </xsl:for-each>
      </p>
      <xsl:if test="not($combined)">
        <script language="JavaScript">
          &lt;!--
          function getCookie(name, defaultValue)
            {
          	var ca = document.cookie.split(';');
          	for(var j=0;j &lt; ca.length; j++)
              {
          		var c = ca[j].indexOf(name + '=');
              if(c >= 0)
                {
                var value = ca[j].substring(c + name.length + 1, ca[j].length);
                return value;
                }
              }
    	      return defaultValue;
            }
          function setCookie(name, value)
            {
            document.cookie = name + '=' + value;
            }
          function InitialiseWeek()
            {
            var d = getCookie('week', 'all');
            if(d != 'all' &amp;&amp; d != '#' &amp;&amp; document.getElementById)
              {
              var s = document.getElementById('wkSelList');
              if(s)
                {
                var found = 0;
                for(var j=0; j &lt; s.length; j++)
                  if(('' + s.options[j].value) == d)
                    found = j;
                if(found)
                  {
                  s.selectedIndex = found;
                  WeekSelect(s);
                  }
                }
              }
            AnchorOnLoad();
            }
          function WeekSelect(s)
            {
            if(s &amp;&amp; s.options)
              {
              var d = s.options[s.selectedIndex].value;
              if(d == '#')
                {
                s.selectedIndex = 0;
                d = 'all';
                }
              if(d != '#' &amp;&amp; document.getElementById)
                {
                var sp = document.getElementById('wkList');
                if(sp) sp.style.display = (d == 'all') ? "inline" : "none";
          	    <xsl:for-each select="/timetable/span">
                  sp = document.getElementById('span<xsl:value-of select="@id"/>');
                  if(sp) sp.style.display = (d == '<xsl:value-of select="@id"/>' || d == 'all') ? "inline" : "none";
          			</xsl:for-each>
          			setCookie('week', d);
                }
              }
            else
              alert('no s - ' + s);
            }
          --&gt;
        </script>
        <span style="display:none" id="wkSelect">
          <select onChange="WeekSelect(this)" id="wkSelList">
            <option value="#"><xsl:value-of select="/timetable/option/selectwk"/></option>
            <option value="#">---</option>
            <option value="all"><xsl:value-of select="/timetable/option/all"/></option>
            <option value="#">---</option>
      	    <xsl:for-each select="/timetable/span">
      	      <option>
      	        <xsl:attribute name="value">
      	          <xsl:value-of select="@id"/>
      	        </xsl:attribute>
                <xsl:value-of select="description"/>
      	      </option>
      			</xsl:for-each>
          </select>
        </span>
        <script language="JavaScript">
          &lt;!--
          if(document.getElementById) document.getElementById('wkSelect').style.display = "inline";
          --&gt;
        </script>
        <span id="wkList">
        	<hr width="100%"/>
        	<xsl:value-of select="$termweeks"/>: &#160;
    	    <xsl:for-each select="/timetable/span">
    	      <a target="_self">
    	        <xsl:attribute name="href">
    	          <xsl:text>#w</xsl:text><xsl:value-of select="@id"/>
    	        </xsl:attribute>
    	        <xsl:value-of select="title"/>
    	      </a>
    	      <xsl:if test="position() != last()"><xsl:text>, </xsl:text></xsl:if>
    			</xsl:for-each>
    	    <br/>
        	<xsl:value-of select="$termdates"/>: &#160;
    	    <xsl:for-each select="/timetable/span">
    	      <a target="_self">
    	        <xsl:attribute name="href">
    	          <xsl:text>#w</xsl:text><xsl:value-of select="@id"/>
    	        </xsl:attribute>
    	        <xsl:value-of select="@date"/>
    	      </a>
    	      <xsl:if test="position() != last()"><xsl:text>, </xsl:text></xsl:if>
    			</xsl:for-each>
        	<hr width="100%"/>
      	</span>
      </xsl:if>
  	</span>

    <xsl:for-each select="/timetable/span">
      <span>
        <xsl:attribute name="id">
          <xsl:text>span</xsl:text><xsl:value-of select="@id"/>
        </xsl:attribute>
        <xsl:variable name="currSpan" select="."/>
        <a>
          <xsl:attribute name="name">
            <xsl:text>w</xsl:text><xsl:value-of select="@id"/>
          </xsl:attribute>
        </a>
  		  <table border="3">
  	      <thead>
    	      <tr>
              <xsl:if test="not($combined)">
                <th><xsl:attribute name="colspan"><xsl:value-of select="count(/timetable/period) * 4 + 1"/></xsl:attribute>
  		          	<a target="_self" href="#top">
                    <xsl:value-of select="description"/>
                  </a>
  		          </th>
    		      </xsl:if>
              <xsl:if test="$combined">
                <th><xsl:attribute name="colspan"><xsl:value-of select="count(/timetable/period) * 4 + 1"/></xsl:attribute>
                	<xsl:value-of select="description"/>
  		          </th>
    		      </xsl:if>
  		      </tr>
            <tr>
              <th><xsl:value-of select="/timetable/option/day"/></th>
              <xsl:for-each select="/timetable/period">
                <xsl:if test="@times">
                  <th colspan="4"><xsl:value-of select="@times"/></th>
                </xsl:if>
                <xsl:if test="not(@times)">
                  <td colspan="4"/>
                </xsl:if>
              </xsl:for-each>
            </tr>
  	      </thead>
  		    <tbody>
  		      <xsl:for-each select="day">
  		        <xsl:variable name="currDay" select="."/>
              <xsl:variable name="rowCount" select="count(row)"/>
              <xsl:if test="$rowCount &gt; 0">
                <xsl:for-each select="row">
                  <TR>
                    <xsl:variable name="rowID" select="@id"/>
                    <xsl:if test="$rowID = 0">
                      <th>
                        <xsl:attribute name="rowspan"><xsl:value-of select="$rowCount"/></xsl:attribute>
                    	  <xsl:attribute name="class"><xsl:value-of select="$dayClass"/>day<xsl:value-of select="$currDay/@id"/></xsl:attribute>
                        <xsl:value-of select="$currDay/name"/> <br/> <xsl:value-of select="$currDay/date"/>
                      </th>
                    </xsl:if>
<!-- <TD><xsl:value-of select="$rowID"/></TD> -->
                    <xsl:for-each select="/timetable/period">
                      <xsl:variable name="cs" select="@col"/>
                      <xsl:variable name="evCount">
                        <xsl:value-of select="count(/timetable/event[($currDay/@id = day) and (@er = $rowID) and (@ecs &lt; $cs+4) and (@ecs + @ecc &gt; $cs) and (contains(substring(rawweeks, $currSpan/@rawix, $currSpan/@rawlen), 'Y'))])"/>
                      </xsl:variable>
                      <xsl:if test="$evCount = 0">
                        <xsl:if test="@times">
                          <td colspan="4">&#160;&#160;</td>
                        </xsl:if>
                        <xsl:if test="not(@times)">
                          <td colspan="4"/>
                        </xsl:if>
                      </xsl:if>
                      <xsl:if test="$evCount &gt; 0">
                        <xsl:for-each select="/timetable/event[($currDay/@id = day) and (@er = $rowID) and (@ecs &gt;= $cs) and (@ecs &lt; $cs+4) and (contains(substring(rawweeks, $currSpan/@rawix, $currSpan/@rawlen), 'Y'))]">
                          <xsl:sort select="@ecs"/>
                          <xsl:variable name="currEvent" select="."/>
                          <xsl:if test="@sca">
                            <td><xsl:attribute name="colspan"><xsl:value-of select="@sca"/></xsl:attribute>&#160;&#160;</td>
                          </xsl:if>
                          <td>
                            <xsl:attribute name="colspan"><xsl:value-of select="@ecc"/></xsl:attribute>
                            <xsl:attribute name="bgcolor">#<xsl:value-of select="@colour"/></xsl:attribute>
                            <xsl:attribute name="class">ec<xsl:value-of select="@colour"/></xsl:attribute>
<!-- ev<xsl:value-of select="@id"/> found cols=<xsl:value-of select="@ecc"/>  -->
<!--  				              <tbody> -->
             				        <a>
             	                <xsl:attribute name="name">
             	                  <xsl:text>ev</xsl:text><xsl:value-of select="@id"/>
                              </xsl:attribute>
                		        </a>
                            <table>
            				          <xsl:if test="eventname != ''">
        				              	<tr>
                                  <xsl:if test="$titles">
                                    <td valign="top"><b><xsl:value-of select="/timetable/option/eventname"/>:</b></td>
                 				          </xsl:if>
                                  <td class="eventname">
                                    <xsl:value-of select="eventname"/>
                                  </td>
                                </tr>
                              </xsl:if>
                              <xsl:choose>
                                <xsl:when test="$gridTimes or ($timesConditional and (@sca or @scb or @cellshare or @trimmed))">
          				              	<tr>
                                    <xsl:if test="$titles">
                                      <td valign="top"><b><xsl:value-of select="/timetable/option/times"/>:</b></td>
                   				          </xsl:if>
                                    <td>
                                      <xsl:value-of select="prettytimes"/>
                                    </td>
                                  </tr>
               				          </xsl:when>
                                <xsl:when test="category != ''">
          				              	<tr>
                                    <xsl:if test="$titles">
                                      <td valign="top"><b><xsl:value-of select="/timetable/option/evcat"/>:</b></td>
                   				          </xsl:if>
                                    <td>
                                      <xsl:value-of select="category"/>
                      				          <xsl:if test="dept != ''">
                                          (<xsl:value-of select="dept"/>)
                                        </xsl:if>
                                    </td>
                                  </tr>
               				          </xsl:when>
                                <xsl:otherwise>
                				          <xsl:if test="dept != ''">
            				              	<tr>
                                      <xsl:if test="$titles">
                                        <td valign="top"><b><xsl:value-of select="/timetable/option/dept"/>:</b></td>
                     				          </xsl:if>
                                      <td>
                                        <xsl:value-of select="dept"/>
                                      </td>
                                    </tr>
                                  </xsl:if>
               				          </xsl:otherwise>
                              </xsl:choose>
            				          <xsl:if test="$combined and ($currSpan/alleventweeks != rawweeks or $totalweeks)">
        				              	<tr>
                                  <xsl:if test="$titles">
                                    <td valign="top"><b><xsl:value-of select="/timetable/option/weekind"/>:</b></td>
                 				          </xsl:if>
                                  <td>
                        		        <xsl:choose>
                	                    <xsl:when test="$currSpan/alleventweeks = rawweeks and $totalweeks">
                  	                    <xsl:value-of select="$termall"/>
                                        <xsl:text> </xsl:text>
                                        [=<xsl:value-of select="string-length(translate(rawweeks,'N',''))"/>]
                	                    </xsl:when>
                	                    <xsl:when test="@date != '' and prettyweeks != ''">
                                        <xsl:if test="not($titles)"><xsl:value-of select="/timetable/option/weekind"/> </xsl:if>
                  	                    <xsl:value-of select="prettyweeks"/>
                                        <xsl:text> </xsl:text>
                                        (<xsl:value-of select="@date"/>)
                      				          <xsl:if test="$totalweeks">
                                          <xsl:text> </xsl:text>
                                          [=<xsl:value-of select="string-length(translate(rawweeks,'N',''))"/>]
                      				          </xsl:if>
                  	                  </xsl:when>
                	                    <xsl:otherwise>
                                        <xsl:if test="not($titles)"><xsl:value-of select="/timetable/option/weekind"/> </xsl:if>
                  	                    <xsl:value-of select="prettyweeks"/>
                   	                    <xsl:value-of select="@date"/>
                      				          <xsl:if test="$totalweeks">
                                          <xsl:text> </xsl:text>
                                          [=<xsl:value-of select="string-length(translate(rawweeks,'N',''))"/>]
                      				          </xsl:if>
                	                    </xsl:otherwise>
                        		        </xsl:choose>
                                  </td>
                                </tr>
                              </xsl:if>
        				              <xsl:for-each select="resources/*">
        				              	<tr>
                                  <xsl:if test="@title">
                                    <td valign="top"><b><xsl:value-of select="@title"/>:</b></td>
                                  </xsl:if>
                                  <td>
                                    <xsl:for-each select="item">
                                      <xsl:text> </xsl:text>
                                      <nobr>
<!-- FF3bugfix 				                  <xsl:copy-of select="."/> -->
                                        <xsl:if test="a"><a target="_parent">
                                          <xsl:attribute name="href">
                                            <xsl:value-of select="a/@href"/>
                                          </xsl:attribute><xsl:copy-of select="a/*|a/text()"/></a>
                                        </xsl:if>
                                        <xsl:if test="not(a)"><xsl:value-of select="."/></xsl:if>
                                        <xsl:if test="position() != last()"><xsl:text>; &#160;&#10;</xsl:text></xsl:if>
                                      </nobr>
                                    </xsl:for-each>
                                  </td>
                				          <xsl:if test="false and ($rburl) and (name() = 'room')">
                                    <td>
                                      <a target="_self">
                                        <xsl:attribute name="href">javascript:rbe(<xsl:value-of select="$currEvent/@id"/>);</xsl:attribute>
                                        <img src="roomreq.gif" border="0">
                                          <xsl:attribute name="title"><xsl:value-of select="$termrb"/></xsl:attribute>
                                          <xsl:attribute name="alt"><xsl:value-of select="$termrb"/></xsl:attribute>
                                          <xsl:attribute name="xonClick">rbe(<xsl:value-of select="$currEvent/@id"/>);</xsl:attribute>
                                        </img>
                                      </a>
                                    </td>
                				          </xsl:if>
                                </tr>
        					            </xsl:for-each>

        				              <xsl:if test="($rburl) and not(resources/room) and not($currEvent/@global)">
        				              	<tr>
            				              <xsl:if test="$titles">
                                    <td valign="top"><b><nobr><xsl:value-of select="$termrb"/>:</nobr></b></td>
            					            </xsl:if>
                                  <td>
                                    <a target="_self">
                                      <xsl:attribute name="href">javascript:rbe(<xsl:value-of select="$currEvent/@id"/>);</xsl:attribute>
                                      <img src="roomreq.gif" border="0">
                                        <xsl:attribute name="title"><xsl:value-of select="$termrb"/></xsl:attribute>
                                        <xsl:attribute name="alt"><xsl:value-of select="$termrb"/></xsl:attribute>
                                        <xsl:attribute name="xonClick">rbe(<xsl:value-of select="$currEvent/@id"/>);</xsl:attribute>
                                      </img>
                                    </a>
                                  </td>
                                </tr>
        					            </xsl:if>
      
        				              <xsl:if test="id != ''">
        				              	<tr>
            				              <xsl:if test="$titles">
                                    <td valign="top"><b><i><xsl:value-of select="$termid"/>:</i></b></td>
            					            </xsl:if>
                                  <td>
                                    <i>
                				              <xsl:if test="not($titles)">
                                        <xsl:value-of select="$termid"/>:
                					            </xsl:if>
                                      <xsl:for-each select="id">
                                        <xsl:copy-of select="."/>
                                	      <xsl:if test="position() != last()"><xsl:text>; </xsl:text></xsl:if>
                					            </xsl:for-each>
                					          </i>
                                  </td>
                                </tr>
        					            </xsl:if>

        				              <xsl:if test="custom1 != ''">
        				              	<tr>
            				              <xsl:if test="$titles">
                                    <td valign="top"><b><i><xsl:value-of select="$termcustom1"/>:</i></b></td>
            					            </xsl:if>
                                  <td>
                                    <i>
                				              <xsl:if test="not($titles)">
                                        <xsl:value-of select="$termcustom1"/>:
                					            </xsl:if>
                                      <xsl:for-each select="custom1">
                                        <xsl:copy-of select="."/>
                                	      <xsl:if test="position() != last()"><xsl:text>; </xsl:text></xsl:if>
                					            </xsl:for-each>
                					          </i>
                                  </td>
                                </tr>
        					            </xsl:if>

        				              <xsl:if test="custom2 != ''">
        				              	<tr>
            				              <xsl:if test="$titles">
                                    <td valign="top"><b><i><xsl:value-of select="$termcustom2"/>:</i></b></td>
            					            </xsl:if>
                                  <td>
                                    <i>
                				              <xsl:if test="not($titles)">
                                        <xsl:value-of select="$termcustom2"/>:
                					            </xsl:if>
                                      <xsl:for-each select="custom2">
                                        <xsl:copy-of select="."/>
                                	      <xsl:if test="position() != last()"><xsl:text>; </xsl:text></xsl:if>
                					            </xsl:for-each>
                					          </i>
                                  </td>
                                </tr>
        					            </xsl:if>

        				              <xsl:if test="custom3 != ''">
        				              	<tr>
            				              <xsl:if test="$titles">
                                    <td valign="top"><b><i><xsl:value-of select="$termcustom3"/>:</i></b></td>
            					            </xsl:if>
                                  <td>
                                    <i>
                				              <xsl:if test="not($titles)">
                                        <xsl:value-of select="$termcustom3"/>:
                					            </xsl:if>
                                      <xsl:for-each select="custom3">
                                        <xsl:copy-of select="."/>
                                	      <xsl:if test="position() != last()"><xsl:text>; </xsl:text></xsl:if>
                					            </xsl:for-each>
                					          </i>
                                  </td>
                                </tr>
        					            </xsl:if>

        				              <xsl:if test="notes != ''">
        				              	<tr>
            				              <xsl:if test="$titles">
                                    <td valign="top"><b><i><xsl:value-of select="$termnotes"/>:</i></b></td>
            					            </xsl:if>
                                  <td>
                                    <i>
                				              <xsl:if test="not($titles)">
                                        <b><xsl:value-of select="$termnotes"/>:</b><xsl:text> </xsl:text>
                					            </xsl:if>
                                      <xsl:copy-of select="notes"/>
                                    </i>
                                  </td>
                                </tr>
        					            </xsl:if>
                            </table>
<!--    	                </tbody> -->
                          </td>
                          <xsl:if test="@scb">
                            <td><xsl:attribute name="colspan"><xsl:value-of select="@scb"/></xsl:attribute>&#160;&#160;</td>
                          </xsl:if>
                        </xsl:for-each>
                      </xsl:if>
                    </xsl:for-each>
                  </TR>
                </xsl:for-each>
  
              </xsl:if>

       	    </xsl:for-each>
  	      </tbody>
  		  </table>
  		  <br/>
  		</span>
    </xsl:for-each>

    <xsl:for-each select="/timetable/property">
      <xsl:if test="@title">
        <h3><xsl:value-of select="@title"/></h3>
      </xsl:if>
      <xsl:for-each select="*">
        <xsl:variable name="property" select="name()"/>
        <xsl:variable name="title" select="title"/>
        <xsl:variable name="attribute" select="attribute"/>
        <xsl:variable name="href" select="@href"/>
        <table class="toggleouter" border="0" cellpadding="0" cellspacing="0" width="100%">
          <tr>
            <td>
              <span>
                <xsl:attribute name="onclick">toggle('<xsl:value-of select="$property"/>');</xsl:attribute>
                <a>
                  <xsl:attribute name="name"><xsl:value-of select="$property"/></xsl:attribute>
                  <img src="expand.gif">
                    <xsl:attribute name="id"><xsl:value-of select="$property"/>expand</xsl:attribute>
                  </img>
                  <img src="shrink.gif" style="display:none">
                    <xsl:attribute name="id"><xsl:value-of select="$property"/>shrink</xsl:attribute>
                  </img>
                </a>
                <xsl:if test="item">
                  <a target="_self">
                    <xsl:attribute name="href">#<xsl:value-of select="$property"/></xsl:attribute>
                    <xsl:value-of select="$title"/> (<xsl:value-of select="count(item)"/>)</a>
                </xsl:if>
                <xsl:if test="not(item)">
                  <xsl:if test="$href">
                    <a target="_parent"><xsl:attribute name="href"><xsl:value-of select="$href"/></xsl:attribute>
                      <xsl:value-of select="$title"/></a> (0)
                  </xsl:if>
                  <xsl:if test="not($href)">
                    <xsl:value-of select="$title"/> (0)
                  </xsl:if>
                </xsl:if>
              </span>
              <span class="noprint">&#160; <a target="_self" class="toplink" href="#top">^</a></span>
            </td>
          </tr>
          <tr>
            <td>
              <div style="display:none">
                <xsl:attribute name="id"><xsl:value-of select="$property"/>detail</xsl:attribute>
                <table class="toggleinner" border="0" cellpadding="0" cellspacing="0" width="100%">
                  <xsl:for-each select="item">
                	  <tr>
            	        <td width="24px" align="center">
                	      <xsl:if test="position() != last()"><img src="link.gif"/></xsl:if>
                	      <xsl:if test="position() = last()"><img src="lastlink.gif"/></xsl:if>
                      </td>
            	        <td>
<!-- FF3bugfix 		      <xsl:copy-of select="."/> -->
                        <xsl:if test="a"><a target="_parent">
                          <xsl:attribute name="href">
                            <xsl:value-of select="a/@href"/>
                          </xsl:attribute><xsl:copy-of select="a/*|a/text()"/></a>
                        </xsl:if>
                        <xsl:if test="not(a)"><xsl:value-of select="."/></xsl:if>
                        <xsl:if test="@attribute">
                          (<xsl:value-of select="$attribute"/><xsl:text> </xsl:text><xsl:value-of select="@attribute"/>)
                        </xsl:if>
      				          <xsl:if test="(@id) and ($rburl)">
                          <a target="_self">
                            <xsl:attribute name="href">javascript:rbi('<xsl:value-of select="$property"/>','<xsl:value-of select="@id"/>=<xsl:value-of select="@attribute"/>');</xsl:attribute>
                            <img src="roomreq.gif" border="0">
                              <xsl:attribute name="xonClick">rbi('<xsl:value-of select="$property"/>','<xsl:value-of select="@id"/>=<xsl:value-of select="@attribute"/>');</xsl:attribute>
                              <xsl:attribute name="title"><xsl:value-of select="$termrb"/></xsl:attribute>
                              <xsl:attribute name="alt"><xsl:value-of select="$termrb"/></xsl:attribute>
                            </img>
                          </a>
      				          </xsl:if>
                	    </td>
                	  </tr>
                  </xsl:for-each>
                </table>
              </div>
            </td>
          </tr>
        </table>
        <br/>
      </xsl:for-each>
      <xsl:if test="@title">
        <hr/>
      </xsl:if>
    </xsl:for-each>

    <xsl:if test="/timetable/option/recordnotes">
      <h3 id="notes"><xsl:value-of select="$termnotes"/></h3>
      <xsl:copy-of select="/timetable/option/recordnotes"/>
      <hr/>
    </xsl:if>
    <xsl:copy-of select="/timetable/option/footer"/>
    <xsl:if test="$rburl">
      <script language="JavaScript">
      &lt;!--
      var rbifurl;
      function rbe(evid) { rb('.event:' + evid); }
      function rbr(room) { rb('.room:' + room); }
      function rbi(prop, id) { rb('.' + prop + ':' + id); }
      function rb(param)
      {
      var rbif = document.getElementById('rbhidden');
      if(rbif)
        {
        rbifurl = '<xsl:value-of select="$rburl"/>#\\!-'+encodeURIComponent('<xsl:value-of select="$rbsql"/>')+'\\'+encodeURIComponent('<xsl:value-of select="$rbdb"/>')+'\\booking.request.agent:WebPub.maximized'+param;
        var img = new Image();
        img.onerror = function (evt) { alert('<xsl:value-of select="$termrberr"/>'); }
        img.onload = function (evt) { rburl(); }
        img.src = '<xsl:value-of select="$rburl"/>foo/../resource/ctweb/image/celcat-logo.png';
        }
      }
      function rburl()
      {
      window.open(rbifurl, 'roombooker');
      }
      function oldrburl()
      {
      var rbif = document.getElementById('rbhidden');
      if(rbif)
        rbif.src = rbifurl;
      }
      --&gt;
      </script>
      <IFRAME id="rbhidden" style="display:none"></IFRAME>
    </xsl:if>
	</body>
</html>