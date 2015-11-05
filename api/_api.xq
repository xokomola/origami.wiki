xquery version "3.0";

import module namespace i = 'http://xokomola.com/xquery/common/inspect'
    at '/Users/marcvangrootel/data/basex/webapp/common/inspect.xqm'; 

import module namespace res = 'http://theapsgroup.com/locstudio/resources'
    at '/Users/marcvangrootel/data/basex/webapp/locstudio/resources.xqm';

let $resources := 
  <resources base="file:///Users/marcvangrootel/data/origami-webapp/webapp/origami">
    <selectors>
      <include select="*.xqm"/>
      <exclude select="test/*.xqm"/>
      <exclude select="test/**/*.xqm"/>
    </selectors>
  </resources>
let $options := map {
  'output-dir': file:base-dir(),
  'output-file': 'API.md',
  'format': 'md',
  'github-url': 'https://github.com/xokomola/origami',
  'code-base': 'file:///Users/marcvangrootel/data/origami-webapp/webapp/origami',
  'home': 'Home'
}
return
  i:generate-doc(
    res:resource-set($resources),
    $options)