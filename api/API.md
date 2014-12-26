Back: [[Home]]

## Modules

### <a name="d1e8"/>core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

Origami templating.

Requires Basex 8.0 20141221 or later.

> <a name="ix_d1e783" href="#d1e783">xf:add-class</a>, <a name="ix_d1e598" href="#d1e598">xf:after</a>, <a name="ix_d1e637" href="#d1e637">xf:append</a>, <a name="ix_d1e1259" href="#d1e1259">xf:apply</a>, <a name="ix_d1e363" href="#d1e363">xf:at</a>, <a name="ix_d1e559" href="#d1e559">xf:before</a>, <a name="ix_d1e481" href="#d1e481">xf:content</a>, <a name="ix_d1e442" href="#d1e442">xf:do</a>, <a name="ix_d1e1074" href="#d1e1074">xf:element-transformer</a>, <a name="ix_d1e1088" href="#d1e1088">xf:environment</a>, <a name="ix_d1e1099" href="#d1e1099">xf:expr-environment</a>, <a name="ix_d1e229" href="#d1e229">xf:extract</a>, <a name="ix_d1e268" href="#d1e268">xf:extract-inner</a>, <a name="ix_d1e307" href="#d1e307">xf:extract-outer</a>, <a name="ix_d1e78" href="#d1e78">xf:fetch-html</a>, <a name="ix_d1e27" href="#d1e27">xf:html-resource</a>, <a name="ix_d1e402" href="#d1e402">xf:if</a>, <a name="ix_d1e346" href="#d1e346">xf:match</a>, <a name="ix_d1e95" href="#d1e95">xf:parse-html</a>, <a name="ix_d1e677" href="#d1e677">xf:prepend</a>, <a name="ix_d1e862" href="#d1e862">xf:remove-attr</a>, <a name="ix_d1e822" href="#d1e822">xf:remove-class</a>, <a name="ix_d1e901" href="#d1e901">xf:rename</a>, <a name="ix_d1e520" href="#d1e520">xf:replace</a>, <a name="ix_d1e1146" href="#d1e1146">xf:select</a>, <a name="ix_d1e1107" href="#d1e1107">xf:select-all</a>, <a name="ix_d1e744" href="#d1e744">xf:set-attr</a>, <a name="ix_d1e112" href="#d1e112">xf:template</a>, <a name="ix_d1e716" href="#d1e716">xf:text</a>, <a name="ix_d1e61" href="#d1e61">xf:text-resource</a>, <a name="ix_d1e178" href="#d1e178">xf:transform</a>, <a name="ix_d1e979" href="#d1e979">xf:unwrap</a>, <a name="ix_d1e940" href="#d1e940">xf:wrap</a>, <a name="ix_d1e44" href="#d1e44">xf:xml-resource</a>, <a name="ix_d1e1007" href="#d1e1007">xf:xslt</a>

See: <a href="https://github.com/xokomola/origami/blob/master/core.xqm">source</a>

## Functions

### core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

####  <a name="d1e783" href="#ix_d1e783">xf:add-class</a>

~~~xquery
xf:add-class(
  $names as xs:string*)
  as function(node()*) as node()*
~~~

Returns a node transformer that adds one or more class names to
each element in the nodes passed.


~~~xquery
xf:add-class(
  $nodes as node()*,
  $names as xs:string*)
  as node()*
~~~

Add one or more `$names` to the class attribute of `$element`. 
If it doesn't exist it is added.


####  <a name="d1e598" href="#ix_d1e598">xf:after</a>

~~~xquery
xf:after(
  $after as node()*)
  as function(node()*) as node()*
~~~

Returns a node transformer that inserts `$after` after
the nodes passed in.


~~~xquery
xf:after(
  $nodes as node()*,
  $after as node()*)
  as node()*
~~~

Inserts the `$after` nodes, after `$nodes`.


####  <a name="d1e637" href="#ix_d1e637">xf:append</a>

~~~xquery
xf:append(
  $append as node()*)
  as function(node()*) as node()*
~~~

Returns a node transformer that appends `$append` nodes
to the child nodes of each element of `$nodes`.


~~~xquery
xf:append(
  $nodes as node()*,
  $append as node()*)
  as node()*
~~~

Inserts `$append` nodes to the child nodes of each element in
`$nodes`.


####  <a name="d1e1259" href="#ix_d1e1259">xf:apply</a>

~~~xquery
xf:apply(
  $nodes as node()*)
  as element()
~~~

Apply to be used from within templates.


~~~xquery
xf:apply() as function(node()*) as element()
~~~

Returns an apply node transfomrer. When used in `xf:transform` it will
pass the nodes through all tansformation rules similar to 
`<xsl:apply-templates/>` in XSLT.


####  <a name="d1e363" href="#ix_d1e363">xf:at</a>

~~~xquery
xf:at(
  $rule as array(*))
  as function(node()*) as node()*
~~~

Create an transformation rule function.


~~~xquery
xf:at(
  $nodes as node()*,
  $rule as array(*))
  as node()*
~~~

Apply a transformation rule to `$nodes`.


####  <a name="d1e559" href="#ix_d1e559">xf:before</a>

~~~xquery
xf:before(
  $before as node()*)
  as function(node()*) as node()*
~~~

Returns a node transformer that inserts `$before` before
the nodes passed in.


~~~xquery
xf:before(
  $nodes as node()*,
  $before as node()*)
  as node()*
~~~

Inserts the `$before` nodes, before `$nodes`.


####  <a name="d1e481" href="#ix_d1e481">xf:content</a>

~~~xquery
xf:content(
  $content as node()*)
  as function(element()?) as element()?
~~~

Return a node transformer that replaces the child nodes of an
element with `$content`.


~~~xquery
xf:content(
  $element as element()?,
  $content as node()*)
  as element()?
~~~

Replace the child nodes of `$element` with `$content`.


####  <a name="d1e442" href="#ix_d1e442">xf:do</a>

~~~xquery
xf:do(
  $rule as array(*))
  as function(node()*) as node()*
~~~

Build a node transformation function from a rule.


~~~xquery
xf:do(
  $nodes as node()*,
  $rule as array(*))
  as node()*
~~~

Apply a node transformation rule.


####  <a name="d1e1074" href="#ix_d1e1074">xf:element-transformer</a>

~~~xquery
xf:element-transformer(
  $transform as function(element()) as node()*)
  as function(*)
~~~

####  <a name="d1e1088" href="#ix_d1e1088">xf:environment</a>

~~~xquery
xf:environment() as map(*)
~~~

Sets up a default environment which can be customized.
Represents the default bindings for selecting nodes.
The context is set to $nodes and all it's descendant elements.
It also sets up a helper function $in to enable proper checks on tokenized
(space-delimited) attribute values such as @class.


####  <a name="d1e1099" href="#ix_d1e1099">xf:expr-environment</a>

~~~xquery
xf:expr-environment() as map(*)
~~~

####  <a name="d1e229" href="#ix_d1e229">xf:extract</a>

~~~xquery
xf:extract(
  $rules as array(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that only returns selected nodes 
only outermost, in document order and duplicates eliminated.


~~~xquery
xf:extract(
  $nodes as node()*,
  $rules as array(*)*)
  as node()*
~~~

Extracts nodes from input, using the specified rules.


####  <a name="d1e268" href="#ix_d1e268">xf:extract-inner</a>

~~~xquery
xf:extract-inner(
  $rules as array(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that returns selected nodes,
only innermost, in document order and duplicates eliminitated.


~~~xquery
xf:extract-inner(
  $nodes as node()*,
  $rules as array(*)*)
  as node()*
~~~

Apply extractor rules to `$nodes` and return the innermost nodes.


####  <a name="d1e307" href="#ix_d1e307">xf:extract-outer</a>

~~~xquery
xf:extract-outer(
  $rules as array(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that returns selected nodes,
only outermost, in document order and duplicates eliminated.


~~~xquery
xf:extract-outer(
  $nodes as node()*,
  $rules as array(*)*)
  as node()*
~~~

Apply extractor rules to `$nodes` and return the outermost nodes.


####  <a name="d1e78" href="#ix_d1e78">xf:fetch-html</a>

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


####  <a name="d1e402" href="#ix_d1e402">xf:if</a>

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


####  <a name="d1e346" href="#ix_d1e346">xf:match</a>

~~~xquery
xf:match(
  $rule as array(*))
  as map(*)?
~~~

Create a match template.


####  <a name="d1e95" href="#ix_d1e95">xf:parse-html</a>

~~~xquery
xf:parse-html(
  $path as item()*)
  as document-node()
~~~

Parse HTML from a filesystem path.


####  <a name="d1e677" href="#ix_d1e677">xf:prepend</a>

~~~xquery
xf:prepend(
  $prepend as node()*)
  as function(node()*) as node()*
~~~

Returns a node transformer that prepends `$prepend` nodes
to the child nodes of each element of `$nodes`.


~~~xquery
xf:prepend(
  $nodes as node()*,
  $prepend as node()*)
  as node()*
~~~

Inserts `$prepend` nodes before the first child node of each element
in `$nodes`.


####  <a name="d1e862" href="#ix_d1e862">xf:remove-attr</a>

~~~xquery
xf:remove-attr(
  $attributes as item()*)
  as function(node()*) as node()*
~~~

Returns a node transformer that remove attributes.


~~~xquery
xf:remove-attr(
  $nodes as node()*,
  $names as item()*)
  as node()*
~~~

Remove attributes from each element in `$nodes`.


####  <a name="d1e822" href="#ix_d1e822">xf:remove-class</a>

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


####  <a name="d1e901" href="#ix_d1e901">xf:rename</a>

~~~xquery
xf:rename(
  $map as item())
  as function(node()*) as node()*
~~~

Rename element nodes, passing non-element nodes and element
child nodes through unmodified.

Renaming can be done using a:

- `xs:string`: renames all elements
- `map(*)`: looks up the element name in the map and uses the value as the 
  new name
- `function($node as element()) as item()`: passes the element node to the 
  function using the return value as the new element name


~~~xquery
xf:rename(
  $nodes as node()*,
  $map as item())
  as node()*
~~~

Renames elements in `$nodes`.


####  <a name="d1e520" href="#ix_d1e520">xf:replace</a>

~~~xquery
xf:replace(
  $replacement as node()*)
  as function(node()*) as node()*
~~~

Return a node transformer that replaces the nodes passed with
`$replacement`.


~~~xquery
xf:replace(
  $nodes as node()*,
  $replacement as node()*)
  as node()*
~~~

Replace `$nodes` with `$replacement`.


####  <a name="d1e1146" href="#ix_d1e1146">xf:select</a>

~~~xquery
xf:select(
  $selector as xs:string)
  as function(node()*) as node()*
~~~

Find matches for XPath expression string applied to passed in nodes.


~~~xquery
xf:select(
  $nodes as node()*,
  $selector as xs:string)
  as function(node()*) as node()*
~~~

Find matches for XPath expression string applied to passed in nodes.


####  <a name="d1e1107" href="#ix_d1e1107">xf:select-all</a>

~~~xquery
xf:select-all(
  $selector as xs:string)
  as function(node()*) as node()*
~~~

Find matches for XPath expression string applied to passed in nodes
including all descendents.


~~~xquery
xf:select-all(
  $nodes as node()*,
  $selector as xs:string)
  as function(node()*) as node()*
~~~

Find matches for XPath expression string applied to passed in nodes
including all descendents.


####  <a name="d1e744" href="#ix_d1e744">xf:set-attr</a>

~~~xquery
xf:set-attr(
  $attributes as item())
  as function(node()*) as node()*
~~~

Returns a node transformer that sets attributes using a map
on each element in the nodes passed.


~~~xquery
xf:set-attr(
  $nodes as node()*,
  $attributes as item())
  as node()*
~~~

Set attributes using a map on each element in `$nodes`.


####  <a name="d1e112" href="#ix_d1e112">xf:template</a>

~~~xquery
xf:template(
  $template as node(),
  $selector as array(*)?,
  $model as item()*)
  as function(*)
~~~

Returns a template function.


~~~xquery
xf:template(
  $template as node(),
  $model as item()*)
  as function(*)
~~~

Apply `$template` to template function.


~~~xquery
xf:template(
  $template as node())
  as function(*)
~~~

Template identity transform.


####  <a name="d1e716" href="#ix_d1e716">xf:text</a>

~~~xquery
xf:text() as function(node()*) as node()*
~~~

Returns a node transformer that returns a text node with
the space normalized string value of a node.


~~~xquery
xf:text(
  $nodes as item()*)
  as text()?
~~~

Outputs the text value of `$nodes`.


####  <a name="d1e61" href="#ix_d1e61">xf:text-resource</a>

~~~xquery
xf:text-resource(
  $url-or-path as item()*)
  as xs:string?
~~~

Load a plain text resource.


####  <a name="d1e178" href="#ix_d1e178">xf:transform</a>

~~~xquery
xf:transform(
  $rules as array(*)*)
  as function(node()*) as node()*
~~~

Returns a Transformer function.


~~~xquery
xf:transform(
  $nodes as node()*,
  $rules as array(*)*)
  as node()*
~~~

Transform input, using the specified rules.


~~~xquery
xf:transform() as item()*
~~~

Identity transformer.


####  <a name="d1e979" href="#ix_d1e979">xf:unwrap</a>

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


####  <a name="d1e940" href="#ix_d1e940">xf:wrap</a>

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


####  <a name="d1e1007" href="#ix_d1e1007">xf:xslt</a>

~~~xquery
xf:xslt(
  $stylesheet as item())
  as function(node()*) as node()*
~~~

Returns a node transformer that transforms nodes using
an XSLT stylesheet.


~~~xquery
xf:xslt(
  $stylesheet as item(),
  $params as item())
  as function(node()*) as node()*
~~~

Returns a node transformer that transforms nodes using
an XSLT stylesheet with parameters.


~~~xquery
xf:xslt(
  $nodes as node()*,
  $stylesheet as item(),
  $params as item())
  as node()*
~~~

Transform `$nodes` using XSLT stylesheet.




