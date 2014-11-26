Back: [[Home]]

## Modules

### <a name="d1e8"/>core.xqm (0.3)<br/>http://xokomola.com/xquery/origami

Origami templating.

> <a name="ix_d1e27" href="#d1e27">xf:fetch-html</a>, <a name="ix_d1e44" href="#d1e44">xf:parse-html</a>, <a name="ix_d1e61" href="#d1e61">xf:transform</a>, <a name="ix_d1e111" href="#d1e111">xf:extract</a>, <a name="ix_d1e150" href="#d1e150">xf:extract-inner</a>, <a name="ix_d1e167" href="#d1e167">xf:extract-outer</a>, <a name="ix_d1e184" href="#d1e184">xf:text</a>, <a name="ix_d1e195" href="#d1e195">xf:template</a>, <a name="ix_d1e218" href="#d1e218">xf:select</a>, <a name="ix_d1e235" href="#d1e235">xf:wrap</a>, <a name="ix_d1e274" href="#d1e274">xf:unwrap</a>, <a name="ix_d1e350" href="#d1e350">xf:apply</a>, <a name="ix_d1e415" href="#d1e415">xf:matches</a>

See: <a href="https://github.com/xokomola/origami/blob/master/core.xqm">source</a>

## Functions

### core.xqm (0.3)<br/>http://xokomola.com/xquery/origami

####  <a name="d1e27" href="#ix_d1e27">xf:fetch-html</a>

~~~xquery
xf:fetch-html(
  $url as item()*)
  as document-node()
~~~

Fetch and parse HTML given a URL.


####  <a name="d1e44" href="#ix_d1e44">xf:parse-html</a>

~~~xquery
xf:parse-html(
  $path as item()*)
  as document-node()
~~~

Parse HTML from a filesystem path.


####  <a name="d1e61" href="#ix_d1e61">xf:transform</a>

~~~xquery
xf:transform(
  $templates as map(*)*,
  $input as node()*)
  as node()*
~~~

Transform input, using the specified templates.


~~~xquery
xf:transform(
  $templates as map(*)*)
  as function(node()*) as node()*
~~~

Returns a Transformer function.


~~~xquery
xf:transform() as item()*
~~~

Identity transformer.


####  <a name="d1e111" href="#ix_d1e111">xf:extract</a>

~~~xquery
xf:extract(
  $input as node()*,
  $selectors as function(*)*)
  as node()*
~~~

Extracts nodes from input, using the specified selectors.


~~~xquery
xf:extract(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that only returns selected nodes 
only outermost, in document order and duplicates eliminated.


####  <a name="d1e150" href="#ix_d1e150">xf:extract-inner</a>

~~~xquery
xf:extract-inner(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that returns selected nodes,
only innermost, in document order and duplicates eliminitated.

TODO: when running on 8.0 20141116.135016 or higher then
      xf:distinct-nodes() can be removed due to bugfix
      remove it after 8.0 is released.


####  <a name="d1e167" href="#ix_d1e167">xf:extract-outer</a>

~~~xquery
xf:extract-outer(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that returns selected nodes,
only outermost, in document order and duplicates eliminated.


####  <a name="d1e184" href="#ix_d1e184">xf:text</a>

~~~xquery
xf:text() as function(node()*) as node()*
~~~

Returns a selector step function that returns a text node with
the space normalized string value of a node.


####  <a name="d1e195" href="#ix_d1e195">xf:template</a>

~~~xquery
xf:template(
  $selector as item()*,
  $body as item()*)
  as map(*)?
~~~

Defines a template.

A template takes a selector string or function and
a node transformation function or the items to return as 
the template body.
Providing invalid matcher returns empty sequence.


####  <a name="d1e218" href="#ix_d1e218">xf:select</a>

~~~xquery
xf:select(
  $selectors as item()*)
  as function(node()*) as node()*
~~~

Compose a selector function from a sequence of selector functions or Xpath 
expressions.


####  <a name="d1e235" href="#ix_d1e235">xf:wrap</a>

~~~xquery
xf:wrap(
  $node as element())
  as function(*)
~~~

Returns a selector step function that wraps nodes in
an element `$node`.


~~~xquery
xf:wrap(
  $node as element(),
  $nodes as node()*)
  as node()*
~~~

Wraps `$nodes` in element `$node`.


####  <a name="d1e274" href="#ix_d1e274">xf:unwrap</a>

~~~xquery
xf:unwrap() as function(*)
~~~

Returns a selector step function that removes the outer
element and returns only the child nodes.


~~~xquery
xf:unwrap(
  $nodes as node()*)
  as node()*
~~~

Removes the outer
element and returns only the child nodes.


####  <a name="d1e350" href="#ix_d1e350">xf:apply</a>

~~~xquery
xf:apply(
  $nodes as node()*)
  as element(xf:apply)
~~~

Apply to be used from within templates.


####  <a name="d1e415" href="#ix_d1e415">xf:matches</a>

~~~xquery
xf:matches(
  $selector as xs:string)
  as function(*)
~~~

Returns a function that returns true if the passed in node matches
the selector string.




