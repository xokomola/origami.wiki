Back: [[Home]]

## Modules

### <a name="d1e214"/>core.xqm (0.3)<br/>http://xokomola.com/xquery/origami

Origami templating.

> <a name="ix_d1e233" href="#d1e233">xf:fetch-html</a>, <a name="ix_d1e247" href="#d1e247">xf:parse-html</a>, <a name="ix_d1e261" href="#d1e261">xf:transform</a>, <a name="ix_d1e311" href="#d1e311">xf:extract</a>, <a name="ix_d1e350" href="#d1e350">xf:extract-inner</a>, <a name="ix_d1e364" href="#d1e364">xf:extract-outer</a>, <a name="ix_d1e378" href="#d1e378">xf:text</a>, <a name="ix_d1e386" href="#d1e386">xf:template</a>, <a name="ix_d1e409" href="#d1e409">xf:select</a>, <a name="ix_d1e426" href="#d1e426">xf:wrap</a>, <a name="ix_d1e462" href="#d1e462">xf:unwrap</a>, <a name="ix_d1e487" href="#d1e487">xf:copy-nodes</a>, <a name="ix_d1e511" href="#d1e511">xf:apply-nodes</a>, <a name="ix_d1e535" href="#d1e535">xf:apply</a>, <a name="ix_d1e552" href="#d1e552">xf:select-nodes</a>, <a name="ix_d1e576" href="#d1e576">xf:match-node</a>, <a name="ix_d1e600" href="#d1e600">xf:matches</a>, <a name="ix_d1e618" href="#d1e618">xf:xpath-matches</a>, <a name="ix_d1e637" href="#d1e637">xf:distinct-nodes</a>, <a name="ix_d1e658" href="#d1e658">xf:is-node-in-sequence</a>

See: <a href="https://github.com/xokomola/origami/blob/master/core.xqm">source</a>

### <a name="d1e8"/>test-core.xqm<br/>http://xokomola.com/xquery/origami/tests

Origami tests

Imports: <a href="#d1e214">core.xqm</a>

> <a name="ix_d1e26" href="#d1e26">test:is-template</a>, <a name="ix_d1e40" href="#d1e40">test:template</a>, <a name="ix_d1e50" href="#d1e50">test:matches</a>

See: <a href="https://github.com/xokomola/origami/blob/master/test/test-core.xqm">source</a>

### <a name="d1e66"/>test-extract.xqm<br/>http://xokomola.com/xquery/origami/tests

Origami tests

Imports: <a href="#d1e214">core.xqm</a>

> <a name="ix_d1e84" href="#d1e84">test:extract-document-order</a>, <a name="ix_d1e94" href="#d1e94">test:extract-composed-selectors</a>, <a name="ix_d1e104" href="#d1e104">test:extract-multiple-selectors</a>

See: <a href="https://github.com/xokomola/origami/blob/master/test/test-extract.xqm">source</a>

### <a name="d1e120"/>test-transform.xqm<br/>http://xokomola.com/xquery/origami/tests

Origami tests

Imports: <a href="#d1e214">core.xqm</a>

> <a name="ix_d1e138" href="#d1e138">test:transform-copy</a>, <a name="ix_d1e148" href="#d1e148">test:transform-remove-nodes</a>, <a name="ix_d1e158" href="#d1e158">test:transform-custom-match-fn</a>, <a name="ix_d1e168" href="#d1e168">test:transform-literal-result-template</a>, <a name="ix_d1e178" href="#d1e178">test:transform-namespaces</a>, <a name="ix_d1e188" href="#d1e188">test:transform-with-input</a>, <a name="ix_d1e198" href="#d1e198">test:transform-document</a>

See: <a href="https://github.com/xokomola/origami/blob/master/test/test-transform.xqm">source</a>

## Functions

### core.xqm (0.3)<br/>http://xokomola.com/xquery/origami

####  <a name="d1e233" href="#ix_d1e233">xf:fetch-html</a>

~~~xquery
xf:fetch-html(
  $url as item()*)
  as document-node()
~~~

####  <a name="d1e247" href="#ix_d1e247">xf:parse-html</a>

~~~xquery
xf:parse-html(
  $path as item()*)
  as document-node()
~~~

####  <a name="d1e261" href="#ix_d1e261">xf:transform</a>

~~~xquery
xf:transform(
  $templates as map(*)*,
  $input as node()*)
  as node()*
~~~

Transforms input, using the specified templates.


~~~xquery
xf:transform(
  $templates as map(*)*)
  as function(node()*) as node()*
~~~

Returns a node transformation function.


~~~xquery
xf:transform() as item()*
~~~

Identity transformer.


####  <a name="d1e311" href="#ix_d1e311">xf:extract</a>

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
only outermost in document order and duplicates eleminated.

TODO: when running on 8.0 20141116.135016 or higher then
      xf:distinct-nodes() can be removed due to bugfix
      remove it after 8.0 is released.


####  <a name="d1e350" href="#ix_d1e350">xf:extract-inner</a>

~~~xquery
xf:extract-inner(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

####  <a name="d1e364" href="#ix_d1e364">xf:extract-outer</a>

~~~xquery
xf:extract-outer(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

####  <a name="d1e378" href="#ix_d1e378">xf:text</a>

~~~xquery
xf:text() as function(node()*) as node()*
~~~

####  <a name="d1e386" href="#ix_d1e386">xf:template</a>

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


####  <a name="d1e409" href="#ix_d1e409">xf:select</a>

~~~xquery
xf:select(
  $selectors as item()*)
  as function(node()*) as node()*
~~~

Compose a selector function from a sequence of selectors.
TODO: if only one selector then do not wrap in fold-left


####  <a name="d1e426" href="#ix_d1e426">xf:wrap</a>

~~~xquery
xf:wrap(
  $node as element())
  as function(*)
~~~

Wrap nodes in an element.


~~~xquery
xf:wrap(
  $node as element(),
  $nodes as node()*)
  as node()*
~~~

####  <a name="d1e462" href="#ix_d1e462">xf:unwrap</a>

~~~xquery
xf:unwrap() as function(*)
~~~

Removes the outer elements from nodes.


~~~xquery
xf:unwrap(
  $nodes as node()*)
  as node()*
~~~

####  <a name="d1e487" href="#ix_d1e487">xf:copy-nodes</a>

~~~xquery
%private
xf:copy-nodes(
  $nodes as node()*,
  $xform as map(*)*)
  as node()*
~~~

Copies nodes to output, and calls apply for
nodes that are wrapped inside <xf:apply>.


####  <a name="d1e511" href="#ix_d1e511">xf:apply-nodes</a>

~~~xquery
%private
xf:apply-nodes(
  $nodes as node()*,
  $xform as map(*)*)
  as node()*
~~~

Applies node transformations to nodes.


####  <a name="d1e535" href="#ix_d1e535">xf:apply</a>

~~~xquery
xf:apply(
  $nodes as node()*)
  as element(xf:apply)
~~~

Apply to be used from within templates.


####  <a name="d1e552" href="#ix_d1e552">xf:select-nodes</a>

~~~xquery
%private
xf:select-nodes(
  $nodes as node()*,
  $selectors as function(*)*)
  as node()*
~~~

Return matching nodes.


####  <a name="d1e576" href="#ix_d1e576">xf:match-node</a>

~~~xquery
%private
xf:match-node(
  $node as node(),
  $xform as map(*)*)
  as function(*)?
~~~

Find the first matching template for a node and return
it's node transformation function.


####  <a name="d1e600" href="#ix_d1e600">xf:matches</a>

~~~xquery
xf:matches(
  $selector as xs:string)
  as function(*)
~~~

Returns a function that returns true if the passed in node matches
the selector string.


####  <a name="d1e618" href="#ix_d1e618">xf:xpath-matches</a>

~~~xquery
%private
xf:xpath-matches(
  $selector as xs:string)
  as function(node()*) as node()*
~~~

Find matches for XPath expression string applied to passed in nodes and
all descendants.
It also sets up a helper function to enable proper checks on tokenized
(space-delimited) attribute values such as @class.


####  <a name="d1e637" href="#ix_d1e637">xf:distinct-nodes</a>

~~~xquery
%private
xf:distinct-nodes(
  $nodes as node()*)
  as node()*
~~~

Returns only distinct nodes.


See: [http://www.xqueryfunctions.com/xq/functx_distinct-nodes.html](http://www.xqueryfunctions.com/xq/functx_distinct-nodes.html).

####  <a name="d1e658" href="#ix_d1e658">xf:is-node-in-sequence</a>

~~~xquery
%private
xf:is-node-in-sequence(
  $node as node()?,
  $seq as node()*)
  as xs:boolean
~~~

Is node defined in seq?


See: [http://www.xqueryfunctions.com/xq/functx_is-node-in-sequence.html](http://www.xqueryfunctions.com/xq/functx_is-node-in-sequence.html).



### test-core.xqm<br/>http://xokomola.com/xquery/origami/tests

####  <a name="d1e26" href="#ix_d1e26">test:is-template</a>

~~~xquery
test:is-template(
  $tpl as map(*)?)
  as item()*
~~~

####  <a name="d1e40" href="#ix_d1e40">test:template</a>

~~~xquery
%unit:test
test:template() as item()*
~~~

####  <a name="d1e50" href="#ix_d1e50">test:matches</a>

~~~xquery
%unit:test
test:matches() as item()*
~~~



### test-extract.xqm<br/>http://xokomola.com/xquery/origami/tests

####  <a name="d1e84" href="#ix_d1e84">test:extract-document-order</a>

~~~xquery
%unit:test
test:extract-document-order() as item()*
~~~

####  <a name="d1e94" href="#ix_d1e94">test:extract-composed-selectors</a>

~~~xquery
%unit:test
test:extract-composed-selectors() as item()*
~~~

####  <a name="d1e104" href="#ix_d1e104">test:extract-multiple-selectors</a>

~~~xquery
%unit:test
test:extract-multiple-selectors() as empty-sequence()
~~~



### test-transform.xqm<br/>http://xokomola.com/xquery/origami/tests

####  <a name="d1e138" href="#ix_d1e138">test:transform-copy</a>

~~~xquery
%unit:test
test:transform-copy() as item()*
~~~

####  <a name="d1e148" href="#ix_d1e148">test:transform-remove-nodes</a>

~~~xquery
%unit:test
test:transform-remove-nodes() as item()*
~~~

####  <a name="d1e158" href="#ix_d1e158">test:transform-custom-match-fn</a>

~~~xquery
%unit:test
test:transform-custom-match-fn() as empty-sequence()
~~~

####  <a name="d1e168" href="#ix_d1e168">test:transform-literal-result-template</a>

~~~xquery
%unit:test
test:transform-literal-result-template() as empty-sequence()
~~~

####  <a name="d1e178" href="#ix_d1e178">test:transform-namespaces</a>

~~~xquery
%unit:test
test:transform-namespaces() as item()*
~~~

####  <a name="d1e188" href="#ix_d1e188">test:transform-with-input</a>

~~~xquery
%unit:test
test:transform-with-input() as empty-sequence()
~~~

####  <a name="d1e198" href="#ix_d1e198">test:transform-document</a>

~~~xquery
%unit:test
test:transform-document() as empty-sequence()
~~~



