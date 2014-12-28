Back: [[Home]]

## Modules

### <a name="d1e8"/>core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

Origami templating.

Requires Basex 8.0 20141221 or later.

> <a name="ix_d1e843" href="#d1e843">xf:add-class</a>, <a name="ix_d1e659" href="#d1e659">xf:after</a>, <a name="ix_d1e698" href="#d1e698">xf:append</a>, <a name="ix_d1e1320" href="#d1e1320">xf:apply</a>, <a name="ix_d1e363" href="#d1e363">xf:at</a>, <a name="ix_d1e619" href="#d1e619">xf:before</a>, <a name="ix_d1e541" href="#d1e541">xf:content</a>, <a name="ix_d1e402" href="#d1e402">xf:do</a>, <a name="ix_d1e442" href="#d1e442">xf:each</a>, <a name="ix_d1e1134" href="#d1e1134">xf:element-transformer</a>, <a name="ix_d1e1148" href="#d1e1148">xf:environment</a>, <a name="ix_d1e1159" href="#d1e1159">xf:expr-environment</a>, <a name="ix_d1e229" href="#d1e229">xf:extract</a>, <a name="ix_d1e268" href="#d1e268">xf:extract-inner</a>, <a name="ix_d1e307" href="#d1e307">xf:extract-outer</a>, <a name="ix_d1e78" href="#d1e78">xf:fetch-html</a>, <a name="ix_d1e27" href="#d1e27">xf:html-resource</a>, <a name="ix_d1e502" href="#d1e502">xf:if</a>, <a name="ix_d1e346" href="#d1e346">xf:match</a>, <a name="ix_d1e95" href="#d1e95">xf:parse-html</a>, <a name="ix_d1e737" href="#d1e737">xf:prepend</a>, <a name="ix_d1e922" href="#d1e922">xf:remove-attr</a>, <a name="ix_d1e883" href="#d1e883">xf:remove-class</a>, <a name="ix_d1e961" href="#d1e961">xf:rename</a>, <a name="ix_d1e580" href="#d1e580">xf:replace</a>, <a name="ix_d1e1206" href="#d1e1206">xf:select</a>, <a name="ix_d1e1167" href="#d1e1167">xf:select-all</a>, <a name="ix_d1e804" href="#d1e804">xf:set-attr</a>, <a name="ix_d1e112" href="#d1e112">xf:template</a>, <a name="ix_d1e776" href="#d1e776">xf:text</a>, <a name="ix_d1e61" href="#d1e61">xf:text-resource</a>, <a name="ix_d1e178" href="#d1e178">xf:transform</a>, <a name="ix_d1e1039" href="#d1e1039">xf:unwrap</a>, <a name="ix_d1e1000" href="#d1e1000">xf:wrap</a>, <a name="ix_d1e44" href="#d1e44">xf:xml-resource</a>, <a name="ix_d1e1068" href="#d1e1068">xf:xslt</a>

See: <a href="https://github.com/xokomola/origami/blob/master/core.xqm">source</a>

## Functions

### core.xqm (0.4)<br/>http://xokomola.com/xquery/origami

####  <a name="d1e843" href="#ix_d1e843">xf:add-class</a>

~~~xquery
xf:add-class(
  $names as xs:string*)
  as function(item()*) as item()*
~~~

Create a node transformer that adds one or more class names to
each element in the nodes passed.


~~~xquery
xf:add-class(
  $nodes as item()*,
  $names as xs:string*)
  as item()*
~~~

Add one or more `$names` to the class attribute of `$element`. 
If it doesn't exist it is added.


####  <a name="d1e659" href="#ix_d1e659">xf:after</a>

~~~xquery
xf:after(
  $after as item()*)
  as function(item()*) as item()*
~~~

Create a node transformer that inserts `$after` after
the nodes passed in.


~~~xquery
xf:after(
  $nodes as item()*,
  $after as item()*)
  as item()*
~~~

Inserts the `$after` nodes, after `$nodes`.


####  <a name="d1e698" href="#ix_d1e698">xf:append</a>

~~~xquery
xf:append(
  $append as item()*)
  as function(item()*) as item()*
~~~

Create a node transformer that appends `$append` nodes
to the child nodes of each element of `$nodes`.


~~~xquery
xf:append(
  $nodes as item()*,
  $append as item()*)
  as item()*
~~~

Inserts `$append` nodes to the child nodes of each element in
`$nodes`.


####  <a name="d1e1320" href="#ix_d1e1320">xf:apply</a>

~~~xquery
xf:apply(
  $nodes as item()*)
  as element()
~~~

Apply to be used from within templates.


~~~xquery
xf:apply() as function(item()*) as element()
~~~

Returns an apply node transfomrer. When used in `xf:transform` it will
pass the nodes through all tansformation rules similar to 
`<xsl:apply-templates/>` in XSLT.


####  <a name="d1e363" href="#ix_d1e363">xf:at</a>

~~~xquery
xf:at(
  $rule as array(*))
  as function(item()*) as item()*
~~~

Create a selector function from a rule.


~~~xquery
xf:at(
  $nodes as item()*,
  $rule as array(*))
  as item()*
~~~

Apply a transformation rule to input nodes.


####  <a name="d1e619" href="#ix_d1e619">xf:before</a>

~~~xquery
xf:before(
  $before as item()*)
  as function(item()*) as item()*
~~~

Create a node transformer that inserts `$before` before
the nodes passed in.


~~~xquery
xf:before(
  $nodes as item()*,
  $before as item()*)
  as item()*
~~~

Inserts the `$before` nodes, before `$nodes`.


####  <a name="d1e541" href="#ix_d1e541">xf:content</a>

~~~xquery
xf:content(
  $content as item()*)
  as function(item()*) as item()*
~~~

Create a node transformer that replaces the child nodes of an
element with `$content`.


~~~xquery
xf:content(
  $nodes as item()*,
  $content as item()*)
  as item()*
~~~

Replace the child nodes of `$element` with `$content`.


####  <a name="d1e402" href="#ix_d1e402">xf:do</a>

~~~xquery
xf:do(
  $rule as array(*))
  as function(item()*) as item()*
~~~

Create a node transformer that applies a node transformation rule to a
sequence of input nodes.


~~~xquery
xf:do(
  $nodes as item()*,
  $rule as array(*))
  as item()*
~~~

Apply a node transformation rule to a sequence of nodes.


####  <a name="d1e442" href="#ix_d1e442">xf:each</a>

~~~xquery
xf:each(
  $rule as array(*))
  as function(item()*) as item()*
~~~

Create a node transformer that applies a node transformation rule to each 
individual input node.


~~~xquery
xf:each(
  $nodes as item()*,
  $rule as array(*))
  as item()*
~~~

Apply a node transformation rule to each individual input node.


####  <a name="d1e1134" href="#ix_d1e1134">xf:element-transformer</a>

~~~xquery
xf:element-transformer(
  $transform as function(element()) as item()*)
  as function(*)
~~~

####  <a name="d1e1148" href="#ix_d1e1148">xf:environment</a>

~~~xquery
xf:environment() as map(*)
~~~

Sets up a default environment which can be customized.
Represents the default bindings for selecting nodes.
The context is set to $nodes and all it's descendant elements.
It also sets up a helper function $in to enable proper checks on tokenized
(space-delimited) attribute values such as @class.


####  <a name="d1e1159" href="#ix_d1e1159">xf:expr-environment</a>

~~~xquery
xf:expr-environment() as map(*)
~~~

####  <a name="d1e229" href="#ix_d1e229">xf:extract</a>

~~~xquery
xf:extract(
  $rules as array(*)*)
  as function(item()*) as item()*
~~~

Returns an extractor function that only returns selected nodes 
only outermost, in document order and duplicates eliminated.


~~~xquery
xf:extract(
  $nodes as item()*,
  $rules as array(*)*)
  as item()*
~~~

Extracts nodes from input, using the specified rules.


####  <a name="d1e268" href="#ix_d1e268">xf:extract-inner</a>

~~~xquery
xf:extract-inner(
  $rules as array(*)*)
  as function(item()*) as item()*
~~~

Returns an extractor function that returns selected nodes,
only innermost, in document order and duplicates eliminitated.


~~~xquery
xf:extract-inner(
  $nodes as item()*,
  $rules as array(*)*)
  as item()*
~~~

Apply extractor rules to `$nodes` and return the innermost nodes.


####  <a name="d1e307" href="#ix_d1e307">xf:extract-outer</a>

~~~xquery
xf:extract-outer(
  $rules as array(*)*)
  as function(item()*) as item()*
~~~

Returns an extractor function that returns selected nodes,
only outermost, in document order and duplicates eliminated.


~~~xquery
xf:extract-outer(
  $nodes as item()*,
  $rules as array(*)*)
  as item()*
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


####  <a name="d1e502" href="#ix_d1e502">xf:if</a>

~~~xquery
xf:if(
  $conditions as item()*)
  as function(item()*) as item()*
~~~

Only nodes for which the chain of expressions evaluates to `true()`
are passed through.


~~~xquery
xf:if(
  $nodes as item()*,
  $conditions as item()*)
  as item()*
~~~

Filter nodes based on evaluating a chain of expressions, letting only
those nodes through for which it returns `true()`.


####  <a name="d1e346" href="#ix_d1e346">xf:match</a>

~~~xquery
xf:match(
  $rule as array(*))
  as map(*)?
~~~

Create a match function from a rule.


####  <a name="d1e95" href="#ix_d1e95">xf:parse-html</a>

~~~xquery
xf:parse-html(
  $path as item()*)
  as document-node()
~~~

Parse HTML from a filesystem path.


####  <a name="d1e737" href="#ix_d1e737">xf:prepend</a>

~~~xquery
xf:prepend(
  $prepend as item()*)
  as function(item()*) as item()*
~~~

Create a node transformer that prepends `$prepend` nodes
to the child nodes of each element of `$nodes`.


~~~xquery
xf:prepend(
  $nodes as item()*,
  $prepend as item()*)
  as item()*
~~~

Inserts `$prepend` nodes before the first child node of each element
in `$nodes`.


####  <a name="d1e922" href="#ix_d1e922">xf:remove-attr</a>

~~~xquery
xf:remove-attr(
  $attributes as item()*)
  as function(item()*) as item()*
~~~

Create a node transformer that remove attributes.

If a name cannot be used as an attribute name (xs:QName) then
it will be silently ignored.


~~~xquery
xf:remove-attr(
  $nodes as item()*,
  $names as item()*)
  as item()*
~~~

Remove attributes from each element in `$nodes`.


####  <a name="d1e883" href="#ix_d1e883">xf:remove-class</a>

~~~xquery
xf:remove-class(
  $names as xs:string*)
  as function(item()*) as item()*
~~~

Create a node transformer that removes one or more `$names` from the 
class attribute. If the class attribute is empty after removing names it will 
be removed from the element.


~~~xquery
xf:remove-class(
  $nodes as item()*,
  $names as xs:string*)
  as item()*
~~~

Remove one or more `$names` from the class attribute of `$element`.
If the class attribute is empty after removing names it will be removed
from the element.


####  <a name="d1e961" href="#ix_d1e961">xf:rename</a>

~~~xquery
xf:rename(
  $map as item())
  as function(item()*) as item()*
~~~

Create a node-transformer that renames element nodes, passing non-element 
nodes and element child nodes through unmodified.

Renaming can be done using a:

- `xs:string`: renames all elements
- `map(*)`: looks up the element name in the map and uses the value as the 
  new name
- `function($node as element()) as item()`: passes the element node to the 
  function using the return value as the new element name


~~~xquery
xf:rename(
  $nodes as item()*,
  $map as item())
  as item()*
~~~

Renames elements in `$nodes`.


####  <a name="d1e580" href="#ix_d1e580">xf:replace</a>

~~~xquery
xf:replace(
  $replacement as item()*)
  as function(item()*) as item()*
~~~

Create a node transformer that replaces the nodes passed with
`$replacement`.


~~~xquery
xf:replace(
  $nodes as item()*,
  $replacement as item()*)
  as item()*
~~~

Replace `$nodes` with `$replacement`.


####  <a name="d1e1206" href="#ix_d1e1206">xf:select</a>

~~~xquery
xf:select(
  $selector as xs:string)
  as function(item()*) as item()*
~~~

Find matches for XPath expression string applied to passed in nodes.


~~~xquery
xf:select(
  $nodes as item()*,
  $selector as xs:string)
  as function(item()*) as item()*
~~~

Find matches for XPath expression string applied to passed in nodes.


####  <a name="d1e1167" href="#ix_d1e1167">xf:select-all</a>

~~~xquery
xf:select-all(
  $selector as xs:string)
  as function(item()*) as item()*
~~~

Find matches for XPath expression string applied to passed in nodes
including all descendents.


~~~xquery
xf:select-all(
  $nodes as node()*,
  $selector as xs:string)
  as function(item()*) as item()*
~~~

Find matches for XPath expression string applied to passed in nodes
including all descendents.


####  <a name="d1e804" href="#ix_d1e804">xf:set-attr</a>

~~~xquery
xf:set-attr(
  $attributes as item())
  as function(item()*) as item()*
~~~

Create a node transformer that sets attributes using a map
on each element in the nodes passed.

Map keys must be valid as QNames or they will be ignored.


~~~xquery
xf:set-attr(
  $nodes as item()*,
  $attributes as item())
  as item()*
~~~

Set attributes using a map on each element in `$nodes`.


####  <a name="d1e112" href="#ix_d1e112">xf:template</a>

~~~xquery
xf:template(
  $template as item()*,
  $selector as array(*)?,
  $model as item()*)
  as function(*)
~~~

Returns a template function.


~~~xquery
xf:template(
  $template as item(),
  $model as item()*)
  as function(*)
~~~

Apply `$template` to template function.


~~~xquery
xf:template(
  $template as item())
  as function(*)
~~~

Template identity transform.


####  <a name="d1e776" href="#ix_d1e776">xf:text</a>

~~~xquery
xf:text() as function(item()*) as item()*
~~~

Create a node transformer that returns a text node with
the space normalized string value of a node.


~~~xquery
xf:text(
  $nodes as item()*)
  as item()*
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
  as function(item()*) as item()*
~~~

Returns a Transformer function.


~~~xquery
xf:transform(
  $nodes as item()*,
  $rules as array(*)*)
  as item()*
~~~

Transform input, using the specified rules.


~~~xquery
xf:transform() as item()*
~~~

Identity transformer.


####  <a name="d1e1039" href="#ix_d1e1039">xf:unwrap</a>

~~~xquery
xf:unwrap() as function(item()*) as item()*
~~~

Create a node transformer that removes (unwraps) the
outer element of all nodes that are elements. Other nodes
are passed through unmodified.

This function is safe for use as a node selector.


~~~xquery
xf:unwrap(
  $nodes as item()*)
  as item()*
~~~

Unwraps all nodes that are elements.


####  <a name="d1e1000" href="#ix_d1e1000">xf:wrap</a>

~~~xquery
xf:wrap(
  $element-spec as item())
  as function(item()*) as element()?
~~~

Create a node transformer that wraps nodes in
an element `$element` and adding attributes from `$map` if present.
Attributes already on `$element` cannot be overwritten.
An empty sequence will not be wrapped.


~~~xquery
xf:wrap(
  $nodes as item()*,
  $element-spec as item())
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


####  <a name="d1e1068" href="#ix_d1e1068">xf:xslt</a>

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
  as function(item()*) as item()*
~~~

Create a node transformer that transforms nodes using
an XSLT stylesheet with parameters.


~~~xquery
xf:xslt(
  $nodes as item()*,
  $stylesheet as item(),
  $params as item())
  as item()*
~~~

Transform `$nodes` using XSLT stylesheet.




