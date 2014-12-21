Back: [[Home]]

## Modules

### <a name="d1e8"/>core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

Origami templating.

Requires Basex 8.0 20141221 or later.

> <a name="ix_d1e761" href="#d1e761">xf:add-class</a>, <a name="ix_d1e585" href="#d1e585">xf:after</a>, <a name="ix_d1e622" href="#d1e622">xf:append</a>, <a name="ix_d1e1177" href="#d1e1177">xf:apply</a>, <a name="ix_d1e274" href="#d1e274">xf:at</a>, <a name="ix_d1e549" href="#d1e549">xf:before</a>, <a name="ix_d1e404" href="#d1e404">xf:content</a>, <a name="ix_d1e441" href="#d1e441">xf:content-if</a>, <a name="ix_d1e365" href="#d1e365">xf:do</a>, <a name="ix_d1e1000" href="#d1e1000">xf:element-transformer</a>, <a name="ix_d1e1015" href="#d1e1015">xf:environment</a>, <a name="ix_d1e1026" href="#d1e1026">xf:expr-environment</a>, <a name="ix_d1e145" href="#d1e145">xf:extract</a>, <a name="ix_d1e184" href="#d1e184">xf:extract-inner</a>, <a name="ix_d1e221" href="#d1e221">xf:extract-outer</a>, <a name="ix_d1e61" href="#d1e61">xf:fetch-html</a>, <a name="ix_d1e27" href="#d1e27">xf:html-resource</a>, <a name="ix_d1e326" href="#d1e326">xf:if</a>, <a name="ix_d1e257" href="#d1e257">xf:match</a>, <a name="ix_d1e78" href="#d1e78">xf:parse-html</a>, <a name="ix_d1e661" href="#d1e661">xf:prepend</a>, <a name="ix_d1e840" href="#d1e840">xf:remove-attr</a>, <a name="ix_d1e800" href="#d1e800">xf:remove-class</a>, <a name="ix_d1e477" href="#d1e477">xf:replace</a>, <a name="ix_d1e513" href="#d1e513">xf:replace-if</a>, <a name="ix_d1e1070" href="#d1e1070">xf:select</a>, <a name="ix_d1e1034" href="#d1e1034">xf:select-all</a>, <a name="ix_d1e725" href="#d1e725">xf:set-attr</a>, <a name="ix_d1e700" href="#d1e700">xf:text</a>, <a name="ix_d1e95" href="#d1e95">xf:transform</a>, <a name="ix_d1e915" href="#d1e915">xf:unwrap</a>, <a name="ix_d1e876" href="#d1e876">xf:wrap</a>, <a name="ix_d1e44" href="#d1e44">xf:xml-resource</a>, <a name="ix_d1e943" href="#d1e943">xf:xslt</a>

See: <a href="https://github.com/xokomola/origami/blob/master/core.xqm">source</a>

## Functions

### core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

####  <a name="d1e761" href="#ix_d1e761">xf:add-class</a>

~~~xquery
xf:add-class(
  $names as xs:string*)
  as function(node()*) as node()*
~~~

Add one or more `$names` to a class attribute.


~~~xquery
xf:add-class(
  $nodes as node()*,
  $names as xs:string*)
  as node()*
~~~

Add one or more `$names` to the class attribute of `$element`. 
If it doesn't exist it is added.


####  <a name="d1e585" href="#ix_d1e585">xf:after</a>

~~~xquery
xf:after(
  $after as node()*)
  as function(node()*) as node()*
~~~

Inserts nodes after the current node.


~~~xquery
xf:after(
  $nodes as node()*,
  $after as node()*)
  as node()*
~~~

####  <a name="d1e622" href="#ix_d1e622">xf:append</a>

~~~xquery
xf:append(
  $append as node()*)
  as function(node()*) as node()*
~~~

Inserts nodes as first child, before the current content.


~~~xquery
xf:append(
  $nodes as node()*,
  $append as node()*)
  as node()*
~~~

Inserts nodes as last child, after the current content.


####  <a name="d1e1177" href="#ix_d1e1177">xf:apply</a>

~~~xquery
xf:apply(
  $nodes as node()*)
  as element(xf:apply)
~~~

Apply to be used from within templates.


####  <a name="d1e274" href="#ix_d1e274">xf:at</a>

~~~xquery
xf:at(
  $steps as array(*))
  as function(node()*) as node()*
~~~

~~~xquery
xf:at(
  $nodes as node()*,
  $selector as item()*)
  as item()*
~~~

Execute a chain of node selectors.


####  <a name="d1e549" href="#ix_d1e549">xf:before</a>

~~~xquery
xf:before(
  $before as node()*)
  as function(node()*) as node()*
~~~

Inserts nodes before the current node.


~~~xquery
xf:before(
  $nodes as node()*,
  $before as node()*)
  as node()*
~~~

####  <a name="d1e404" href="#ix_d1e404">xf:content</a>

~~~xquery
xf:content(
  $content as node()*)
  as function(element()?) as element()?
~~~

Replace the content (child nodes) of the input node


~~~xquery
xf:content(
  $element as element()?,
  $content as node()*)
  as element()?
~~~

####  <a name="d1e441" href="#ix_d1e441">xf:content-if</a>

~~~xquery
xf:content-if(
  $content as node()*)
  as function(element()?) as element()?
~~~

Only replace the content of the input element when
the content is not empty.


~~~xquery
xf:content-if(
  $element as element()?,
  $content as node()*)
  as element()?
~~~

####  <a name="d1e365" href="#ix_d1e365">xf:do</a>

~~~xquery
xf:do(
  $fns as array(*))
  as function(node()*) as node()*
~~~

Compose a chain of node transformers.


~~~xquery
xf:do(
  $nodes as node()*,
  $fns as array(*))
  as node()*
~~~

Execute a chain of node transformers.


####  <a name="d1e1000" href="#ix_d1e1000">xf:element-transformer</a>

~~~xquery
xf:element-transformer(
  $transform as function(element()) as node()*)
  as function(*)
~~~

####  <a name="d1e1015" href="#ix_d1e1015">xf:environment</a>

~~~xquery
xf:environment() as map(*)
~~~

Sets up a default environment which can be customized.
Represents the default bindings for selecting nodes.
The context is set to $nodes and all it's descendant elements.
It also sets up a helper function $in to enable proper checks on tokenized
(space-delimited) attribute values such as @class.


####  <a name="d1e1026" href="#ix_d1e1026">xf:expr-environment</a>

~~~xquery
xf:expr-environment() as map(*)
~~~

####  <a name="d1e145" href="#ix_d1e145">xf:extract</a>

~~~xquery
xf:extract(
  $selectors as array(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that only returns selected nodes 
only outermost, in document order and duplicates eliminated.


~~~xquery
xf:extract(
  $nodes as node()*,
  $selectors as array(*)*)
  as node()*
~~~

Extracts nodes from input, using the specified selectors.


####  <a name="d1e184" href="#ix_d1e184">xf:extract-inner</a>

~~~xquery
xf:extract-inner(
  $selectors as array(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that returns selected nodes,
only innermost, in document order and duplicates eliminitated.

TODO: when using ['*',()] this should delete the element

TODO: this version still suffers from the problem with transforms
      being done before the inner/outermost which means that 
      they still frustrate the distinct/duplicate nodes stuff


~~~xquery
xf:extract-inner(
  $nodes as node()*,
  $selectors as array(*)*)
  as node()*
~~~

####  <a name="d1e221" href="#ix_d1e221">xf:extract-outer</a>

~~~xquery
xf:extract-outer(
  $selectors as array(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that returns selected nodes,
only outermost, in document order and duplicates eliminated.


~~~xquery
xf:extract-outer(
  $nodes as node()*,
  $selectors as array(*)*)
  as node()*
~~~

####  <a name="d1e61" href="#ix_d1e61">xf:fetch-html</a>

~~~xquery
xf:fetch-html(
  $url as item()*)
  as document-node()
~~~

Fetch and parse HTML given a URL.


####  <a name="d1e27" href="#ix_d1e27">xf:html-resource</a>

~~~xquery
xf:html-resource(
  $url-or-path as item()*)
  as item()*
~~~

Load an HTML resource.


####  <a name="d1e326" href="#ix_d1e326">xf:if</a>

~~~xquery
xf:if(
  $conditions as item()*)
  as function(node()*) as node()*
~~~

Only nodes for which the chain of expressions evaluates to `true()`
are passed through.

TODO: need to do proper xpath expression evaluation (not used descendent)


~~~xquery
xf:if(
  $nodes as node()*,
  $conditions as item()*)
  as node()*
~~~

Filter nodes based on evaluating a chain of expressions, letting only
those nodes through for which it returns `true()`.


####  <a name="d1e257" href="#ix_d1e257">xf:match</a>

~~~xquery
xf:match(
  $template as array(*))
  as map(*)?
~~~

Defines a match template.

A template takes a selector string or function and
a node transformation function or the items to return as 
the template body.
Providing invalid matcher returns empty sequence.


####  <a name="d1e78" href="#ix_d1e78">xf:parse-html</a>

~~~xquery
xf:parse-html(
  $path as item()*)
  as document-node()
~~~

Parse HTML from a filesystem path.


####  <a name="d1e661" href="#ix_d1e661">xf:prepend</a>

~~~xquery
xf:prepend(
  $prepend as node()*)
  as function(node()*) as node()*
~~~

Inserts nodes as last child, after the current content.


~~~xquery
xf:prepend(
  $nodes as node()*,
  $prepend as node()*)
  as node()*
~~~

Inserts nodes as last child, after the current content.


####  <a name="d1e840" href="#ix_d1e840">xf:remove-attr</a>

~~~xquery
xf:remove-attr(
  $attributes as item()*)
  as function(node()*) as node()*
~~~

Remove attributes.


~~~xquery
xf:remove-attr(
  $nodes as node()*,
  $names as item()*)
  as node()*
~~~

####  <a name="d1e800" href="#ix_d1e800">xf:remove-class</a>

~~~xquery
xf:remove-class(
  $names as xs:string*)
  as function(node()*) as node()*
~~~

Remove one or more `$names` from the class attribute.
If the class attribute is empty after removing names it will be removed
from the element.


~~~xquery
xf:remove-class(
  $nodes as node()*,
  $names as xs:string*)
  as node()*
~~~

Remove one or more `$names` from the class attribute of `$element`.
If the class attribute is empty after removing names it will be removed
from the element.


####  <a name="d1e477" href="#ix_d1e477">xf:replace</a>

~~~xquery
xf:replace(
  $replacement as node()*)
  as function(node()*) as node()*
~~~

Replace the current node.


~~~xquery
xf:replace(
  $nodes as node()*,
  $replacement as node()*)
  as node()*
~~~

####  <a name="d1e513" href="#ix_d1e513">xf:replace-if</a>

~~~xquery
xf:replace-if(
  $replacement as node()*)
  as function(node()*) as node()*
~~~

Only replace the input nodes when the replacement
is not empty.


~~~xquery
xf:replace-if(
  $nodes as node()*,
  $replacement as node()*)
  as node()*
~~~

####  <a name="d1e1070" href="#ix_d1e1070">xf:select</a>

~~~xquery
xf:select(
  $selector as xs:string)
  as function(node()*) as node()*
~~~

~~~xquery
xf:select(
  $nodes as node()*,
  $selector as xs:string)
  as function(node()*) as node()*
~~~

####  <a name="d1e1034" href="#ix_d1e1034">xf:select-all</a>

~~~xquery
xf:select-all(
  $selector as xs:string)
  as function(node()*) as node()*
~~~

Find matches for XPath expression string applied to passed in nodes.


~~~xquery
xf:select-all(
  $nodes as node()*,
  $selector as xs:string)
  as function(node()*) as node()*
~~~

####  <a name="d1e725" href="#ix_d1e725">xf:set-attr</a>

~~~xquery
xf:set-attr(
  $attributes as item())
  as function(node()*) as node()*
~~~

Set attributes using a map.


~~~xquery
xf:set-attr(
  $nodes as node()*,
  $attributes as item())
  as node()*
~~~

####  <a name="d1e700" href="#ix_d1e700">xf:text</a>

~~~xquery
xf:text() as function(node()*) as node()*
~~~

Returns a node transformer that returns a text node with
the space normalized string value of a node.


~~~xquery
xf:text(
  $nodes as node()*)
  as text()?
~~~

####  <a name="d1e95" href="#ix_d1e95">xf:transform</a>

~~~xquery
xf:transform(
  $templates as array(*)*)
  as function(node()*) as node()*
~~~

Returns a Transformer function.


~~~xquery
xf:transform(
  $nodes as node()*,
  $templates as array(*)*)
  as node()*
~~~

Transform input, using the specified templates.


~~~xquery
xf:transform() as item()*
~~~

Identity transformer.


####  <a name="d1e915" href="#ix_d1e915">xf:unwrap</a>

~~~xquery
xf:unwrap() as function(node()*) as node()*
~~~

Returns a node transformer that removes (unwraps) the
outer element of all nodes that are elements. Other nodes
are passed through unmodified.

This function is safe for use as a node selector.


~~~xquery
xf:unwrap(
  $nodes as node()*)
  as node()*
~~~

Unwraps all nodes that are elements.


####  <a name="d1e876" href="#ix_d1e876">xf:wrap</a>

~~~xquery
xf:wrap(
  $element as element())
  as function(node()*) as element()?
~~~

Returns a selector step function that wraps nodes in
an element `$element`. An empty sequence will not be
wrapped.


~~~xquery
xf:wrap(
  $nodes as node()*,
  $element as element())
  as element()?
~~~

Wraps `$nodes` in element `$node`. An empty sequence will
not be wrapped.


####  <a name="d1e44" href="#ix_d1e44">xf:xml-resource</a>

~~~xquery
xf:xml-resource(
  $url-or-path as item()*)
  as document-node()?
~~~

Load an XML resource.


####  <a name="d1e943" href="#ix_d1e943">xf:xslt</a>

~~~xquery
xf:xslt(
  $stylesheet as item())
  as function(node()*) as node()*
~~~

~~~xquery
xf:xslt(
  $stylesheet as item(),
  $params as item())
  as function(node()*) as node()*
~~~

~~~xquery
xf:xslt(
  $nodes as node()*,
  $stylesheet as item(),
  $params as item())
  as node()*
~~~



