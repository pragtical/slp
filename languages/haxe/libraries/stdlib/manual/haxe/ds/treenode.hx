import haxe.ds.BalancedTree.TreeNode;

/** A tree node of haxe.ds.BalancedTree. */
class TreeNode {

  /** Use `TreeNode.new(l:TreeNode<K, V>, k:K, v:V, r:TreeNode<K, V>, h:Int = -1)` in the `haxe.ds.BalancedTree.TreeNode` API. */
  function new(l:TreeNode<K, V>, k:K, v:V, r:TreeNode<K, V>, h:Int = -1): Void

  /** Use `TreeNode.key:K` in the `haxe.ds.BalancedTree.TreeNode` API. */
  var key: K

  /** Use `TreeNode.left:TreeNode<K, V>` in the `haxe.ds.BalancedTree.TreeNode` API. */
  var left: TreeNode<K, V>

  /** Use `TreeNode.right:TreeNode<K, V>` in the `haxe.ds.BalancedTree.TreeNode` API. */
  var right: TreeNode<K, V>

  /** Use `TreeNode.value:V` in the `haxe.ds.BalancedTree.TreeNode` API. */
  var value: V

  /** Use `TreeNode.get_height():Int` in the `haxe.ds.BalancedTree.TreeNode` API. */
  function get_height(): Int

  /** Use `TreeNode.toString():String` in the `haxe.ds.BalancedTree.TreeNode` API. */
  function toString(): String

}
