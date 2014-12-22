Back: [[Home]]

## Modules

### <a name="d1e8"/>core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

Origami templating.

Requires Basex 8.0 20141221 or later.

> <a name="ix_d1e807" href="#d1e807">xf:add-class</a>, <a name="ix_d1e632" href="#d1e632">xf:after</a>, <a name="ix_d1e668" href="#d1e668">xf:append</a>, <a name="ix_d1e1224" href="#d1e1224">xf:apply</a>, <a name="ix_d1e320" href="#d1e320">xf:at</a>, <a name="ix_d1e595" href="#d1e595">xf:before</a>, <a name="ix_d1e451" href="#d1e451">xf:content</a>, <a name="ix_d1e487" href="#d1e487">xf:content-if</a>, <a name="ix_d1e411" href="#d1e411">xf:do</a>, <a name="ix_d1e1047" href="#d1e1047">xf:element-transformer</a>, <a name="ix_d1e1061" href="#d1e1061">xf:environment</a>, <a name="ix_d1e1072" href="#d1e1072">xf:expr-environment</a>, <a name="ix_d1e191" href="#d1e191">xf:extract</a>, <a name="ix_d1e231" href="#d1e231">xf:extract-inner</a>, <a name="ix_d1e267" href="#d1e267">xf:extract-outer</a>, <a name="ix_d1e61" href="#d1e61">xf:fetch-html</a>, <a name="ix_d1e27" href="#d1e27">xf:html-resource</a>, <a name="ix_d1e372" href="#d1e372">xf:if</a>, <a name="ix_d1e303" href="#d1e303">xf:match</a>, <a name="ix_d1e78" href="#d1e78">xf:parse-html</a>, <a name="ix_d1e707" href="#d1e707">xf:prepend</a>, <a name="ix_d1e886" href="#d1e886">xf:remove-attr</a>, <a name="ix_d1e847" href="#d1e847">xf:remove-class</a>, <a name="ix_d1e523" href="#d1e523">xf:replace</a>, <a name="ix_d1e559" href="#d1e559">xf:replace-if</a>, <a name="ix_d1e1116" href="#d1e1116">xf:select</a>, <a name="ix_d1e1080" href="#d1e1080">xf:select-all</a>, <a name="ix_d1e771" href="#d1e771">xf:set-attr</a>, <a name="ix_d1e95" href="#d1e95">xf:template</a>, <a name="ix_d1e746" href="#d1e746">xf:text</a>, <a name="ix_d1e141" href="#d1e141">xf:transform</a>, <a name="ix_d1e961" href="#d1e961">xf:unwrap</a>, <a name="ix_d1e922" href="#d1e922">xf:wrap</a>, <a name="ix_d1e44" href="#d1e44">xf:xml-resource</a>, <a name="ix_d1e989" href="#d1e989">xf:xslt</a>

See: <a href="https://github.com/xokomola/origami/blob/master/core.xqm">source</a>

## Functions

### core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

####  <a name="d1e807" href="#ix_d1e807">xf:add-class</a>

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


####  <a name="d1e632" href="#ix_d1e632">xf:after</a>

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

####  <a name="d1e668" href="#ix_d1e668">xf:append</a>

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


####  <a name="d1e1224" href="#ix_d1e1224">xf:apply</a>

~~~xquery
xf:apply(
  $nodes as node()*)
  as element(xf:apply)
~~~

Apply to be used from within templates.


####  <a name="d1e320" href="#ix_d1e320">xf:at</a>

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


####  <a name="d1e595" href="#ix_d1e595">xf:before</a>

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

####  <a name="d1e451" href="#ix_d1e451">xf:content</a>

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

####  <a name="d1e487" href="#ix_d1e487">xf:content-if</a>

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

####  <a name="d1e411" href="#ix_d1e411">xf:do</a>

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


####  <a name="d1e1047" href="#ix_d1e1047">xf:element-transformer</a>

~~~xquery
xf:element-transformer(
  $transform as function(element()) as node()*)
  as function(*)
~~~

####  <a name="d1e1061" href="#ix_d1e1061">xf:environment</a>

~~~xquery
xf:environment() as map(*)
~~~

Sets up a default environment which can be customized.
Represents the default bindings for selecting nodes.
The context is set to $nodes and all it's descendant elements.
It also sets up a helper function $in to enable proper checks on tokenized
(space-delimited) attribute values such as @class.


####  <a name="d1e1072" href="#ix_d1e1072">xf:expr-environment</a>

~~~xquery
xf:expr-environment() as map(*)
~~~

####  <a name="d1e191" href="#ix_d1e191">xf:extract</a>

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


####  <a name="d1e231" href="#ix_d1e231">xf:extract-inner</a>

~~~xquery
xf:extract-inner(
  $selectors as array(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that returns selected nodes,
only innermost, in document order and duplicates eliminitated.


~~~xquery
xf:extract-inner(
  $nodes as node()*,
  $selectors as array(*)*)
  as node()*
~~~

####  <a name="d1e267" href="#ix_d1e267">xf:extract-outer</a>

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


####  <a name="d1e372" href="#ix_d1e372">xf:if</a>

~~~xquery
xf:if(
  $conditions as item()*)
  as function(node()*) as node()*
~~~

Only nodes for which the chain of expressions evaluates to `true()`
are passed through.


~~~xquery
xf:if(
  $nodes as node()*,
  $conditions as item()*)
  as node()*
~~~

Filter nodes based on evaluating a chain of expressions, letting only
those nodes through for which it returns `true()`.


####  <a name="d1e303" href="#ix_d1e303">xf:match</a>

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


####  <a name="d1e707" href="#ix_d1e707">xf:prepend</a>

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


####  <a name="d1e886" href="#ix_d1e886">xf:remove-attr</a>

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

####  <a name="d1e847" href="#ix_d1e847">xf:remove-class</a>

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


####  <a name="d1e523" href="#ix_d1e523">xf:replace</a>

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

####  <a name="d1e559" href="#ix_d1e559">xf:replace-if</a>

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

####  <a name="d1e1116" href="#ix_d1e1116">xf:select</a>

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

####  <a name="d1e1080" href="#ix_d1e1080">xf:select-all</a>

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

####  <a name="d1e771" href="#ix_d1e771">xf:set-attr</a>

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

####  <a name="d1e95" href="#ix_d1e95">xf:template</a>

~~~xquery
xf:template(
  $template as node(),
  $selector as array(*)?,
  $model as item()*)
  as function(*)
~~~

Returns a template.


~~~xquery
xf:template(
  $template as node(),
  $model as item()*)
  as function() as node()*
~~~

####  <a name="d1e746" href="#ix_d1e746">xf:text</a>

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

####  <a name="d1e141" href="#ix_d1e141">xf:transform</a>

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


####  <a name="d1e961" href="#ix_d1e961">xf:unwrap</a>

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


####  <a name="d1e922" href="#ix_d1e922">xf:wrap</a>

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


####  <a name="d1e989" href="#ix_d1e989">xf:xslt</a>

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



