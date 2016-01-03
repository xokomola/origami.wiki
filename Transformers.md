## Transformer functions


## Node transformers

> TODO: revise for 0.6

A node transformation function has a single node argument and returns
the transformed node.

~~~xquery
declare function ul($list as element(list)) { 
  <ul>{ xf:apply($list/node()) }</ul>
};
~~~

Nodes returned by the node transformation function are copied to the
result without further transformation unless they are applied
again. You can transform child nodes using the `xf:apply` function or
using the `<xf:apply/>` element.

~~~xquery
declare function li($item as element(item)) { 
  <li>
    <xf:apply>{ $item/node() }</xf:apply>
  </li> 
};
~~~

## Transformation templates

To create a transformation template use the `xf:template` function and
pass it a selector string and a node transformation function.

An element selector is the name of an element or `*`. An attribute
selector starts with a `@` followed by the name of an attribute or
`*`.

~~~xquery
declare variable $ul-tpl := xf:match(['list', ul#1]);
declare variable $li-tpl := xf:match(['item', li#1]);
~~~

A template is a map that contains a selector function and a node
transformation function.

~~~xquery
$ul-tpl
  
=> map {
    'select': <fn that selects the nodes>,
    'fn': function ($list as element(list)) { ... }
   }
~~~

Supply custom match functions by passing a boolean function as the
first argument.

~~~xquery
declare variable $cust-match := 
  xf:match([
    function($n) { exists($n/@x) }, ul(?)]);
~~~

Supply a literal result fragment as the second argument.

~~~xquery
declare variable $lit-result := 
  xf:match(['*', <foo/>]);
~~~

## Transformers

To create a transformer use the `xf:transform` function and pass it a
sequence of templates.

~~~xquery
declare variable $xformer := xf:transform((['list', ul#1], ['item', li#1]));
~~~

A transformer is a function with a single node sequence argument that
returns the transformed nodes.

~~~xquery
$xformer(
  <list>
    <item>item 1</item>
    <item>item 2</item>
  </list>)

=> <ul>
     <li>item 1</li>
     <li>item 2</li>
   </ul>
~~~

Instead of named functions you can define templates using anonymous
functions as node transformers.

~~~xquery
declare variable $xformer :=
  xf:transform((
    
      ['list', 
        function ($list as element(list)) { 
          <ul>{ xf:apply($list/node()) }</ul> 
        }],
          
      ['item',
        function ($item as element(item)) { 
          <li>{ xf:apply($item/node()) }</li>
        }]        
  ));
~~~

Contrary to XSLT transformations a transformer will act like an
identity transformer when no templates are provided. This makes more
sense for a templating library.

## Remove nodes

To remove nodes create a template that matches these nodes but instead
of a node transformation function provide an empty sequence as the
second argument.

~~~xquery
declare variable $remove-x := xf:match(['x', ()]);
~~~

## Transformer gotchas

To be able to apply further node transformations from inside a node
transformation function you need to tell the transformer to which
nodes it should apply the transformation templates.

You can do this with the `<xf:apply/>` element (or same-named
function) which is a control element. The downside is that certain
XPath expressions may not work as expected anymore.

For example when looking for a node's parent you cannot use `$node/..`
or `$node/parent::*` because this may return the `xf:apply` control
node instead of the original parent of the node.

I decided that the benefits outweigh the cost. In future other control
nodes may be added and, in my opinion, this mechanism provides a
relatively clean separation between the individual node transformation
function and the transformation as a whole.

Additionally, such XPath queries can be encapsulated using helper
functions that simply overlook these `xf:*` elements.

~~~xquery
declare function parent($node) {
  $node/ancestor::*[not(self::xf:*)][1]
};
~~~

