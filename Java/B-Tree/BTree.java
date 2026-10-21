import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

// Generic B-Tree Implementation
public class BTree<T extends Comparable<T>> 
{
    private final int t; // Minimum degree
    private BTreeNode root;

    // Node structure
    private class BTreeNode 
    {
        List<T> keys = new ArrayList<>();            // Stores keys in sorted order
        List<BTreeNode> children = new ArrayList<>();// Stores references to child nodes
        boolean isLeaf = true;                        // True if node has no children

        BTreeNode(boolean isLeaf) 
        {
            this.isLeaf = isLeaf;
        }

        @Override
        public String toString() 
        {
            return keys.toString();
        }
    }

    // Constructor to initialize B-Tree
    public BTree(int t) 
    {
        if (t < 2) 
        {
            throw new IllegalArgumentException("Minimum degree 't' must be at least 2.");
        }
        this.t = t;
        this.root = new BTreeNode(true);
    }

    // =========================================================================
    // INSERTION OPERATION
    // =========================================================================

    public void insert(T key) 
    {
        BTreeNode r = root;

        System.out.println("\n[INSERTION START] Key: " + key);

        // Case 1: Root is full (contains 2*t - 1 keys)
        if (r.keys.size() == (2 * t - 1)) 
        {
            System.out.println(" --> Root node is FULL. Splitting root and increasing tree height.");

            BTreeNode newRoot = new BTreeNode(false);
            root = newRoot;
            newRoot.children.add(r);

            splitChild(newRoot, 0, r);
            insertNonFull(newRoot, key);
        } 
        // Case 2: Root is not full
        else 
        {
            insertNonFull(r, key);
        }
    }

    // Helper method to split a full child
    private void splitChild(BTreeNode parent, int i, BTreeNode fullChild) 
    {
        System.out.println("  [SPLIT ACTION] Splitting full node: " + fullChild);

        BTreeNode newChild = new BTreeNode(fullChild.isLeaf);

        // Move upper (t - 1) keys to newChild
        for (int j = 0; j < t - 1; j++) 
        {
            newChild.keys.add(fullChild.keys.remove(t));
        }

        // Move upper t children to newChild if not leaf
        if (!fullChild.isLeaf) 
        {
            for (int j = 0; j < t; j++) 
            {
                newChild.children.add(fullChild.children.remove(t));
            }
        }

        // Get median key
        T medianKey = fullChild.keys.remove(t - 1);

        System.out.println("    └─ Median key promoted: " + medianKey);

        // Add median key and new child to parent
        parent.children.add(i + 1, newChild);
        parent.keys.add(i, medianKey);
    }

    // Helper method to insert key into non-full node
    private void insertNonFull(BTreeNode node, T key) 
    {
        int i = node.keys.size() - 1;

        if (node.isLeaf) 
        {
            // Find insertion position
            while (i >= 0 && key.compareTo(node.keys.get(i)) < 0) 
            {
                i--;
            }

            node.keys.add(i + 1, key);
            System.out.println(" --> Inserted into leaf node: " + node);
        } 
        else 
        {
            // Find child to descend
            while (i >= 0 && key.compareTo(node.keys.get(i)) < 0) 
            {
                i--;
            }
            i++;

            BTreeNode child = node.children.get(i);

            // Split child if full before descending
            if (child.keys.size() == (2 * t - 1)) 
            {
                System.out.println(" --> Target child " + child + " is FULL. Splitting...");
                splitChild(node, i, child);

                if (key.compareTo(node.keys.get(i)) > 0) 
                {
                    i++;
                }
            }

            insertNonFull(node.children.get(i), key);
        }
    }

    // =========================================================================
    // DELETION OPERATION
    // =========================================================================

    public void remove(T key) 
    {
        if (root.keys.isEmpty()) 
        {
            System.out.println("Tree is empty. Cannot delete.");
            return;
        }

        System.out.println("\n[DELETION START] Key: " + key);
        remove(root, key);

        // If root keys become empty, update root
        if (root.keys.isEmpty()) 
        {
            if (root.isLeaf) 
            {
                root = new BTreeNode(true); // Empty root leaf
            } 
            else 
            {
                root = root.children.get(0); // Height decreases
                System.out.println(" --> Root became empty. Tree height decreased.");
            }
        }
    }

    private void remove(BTreeNode node, T key) 
    {
        int idx = findKey(node, key);

        // Case A: Key is found in current node
        if (idx < node.keys.size() && node.keys.get(idx).compareTo(key) == 0) 
        {
            if (node.isLeaf) 
            {
                // Case 1: Key is in leaf node, directly remove it
                node.keys.remove(idx);
                System.out.println(" --> Removed key directly from leaf node: " + node);
            } 
            else 
            {
                // Case 2: Key is in internal node
                removeFromNonLeaf(node, idx);
            }
        } 
        else 
        {
            // Case B: Key is not present in current node
            if (node.isLeaf) 
            {
                System.out.println(" --> Key " + key + " does not exist in the tree.");
                return;
            }

            boolean isLastChild = (idx == node.keys.size());

            // Ensure target child has at least 't' keys before descending
            if (node.children.get(idx).keys.size() < t) 
            {
                fill(node, idx);
            }

            // Descend to appropriate child after rebalancing if needed
            if (isLastChild && idx > node.keys.size()) 
            {
                remove(node.children.get(idx - 1), key);
            } 
            else 
            {
                remove(node.children.get(idx), key);
            }
        }
    }

    // Helper to find index of first key >= search key
    private int findKey(BTreeNode node, T key) 
    {
        int idx = 0;
        while (idx < node.keys.size() && node.keys.get(idx).compareTo(key) < 0) 
        {
            idx++;
        }
        return idx;
    }

    // Remove key from an internal node
    private void removeFromNonLeaf(BTreeNode node, int idx) 
    {
        T key = node.keys.get(idx);

        // Case 2a: Left child has at least 't' keys -> replace with predecessor
        if (node.children.get(idx).keys.size() >= t) 
        {
            T pred = getPred(node, idx);
            node.keys.set(idx, pred);
            System.out.println(" --> Replaced with predecessor key: " + pred);
            remove(node.children.get(idx), pred);
        } 
        // Case 2b: Right child has at least 't' keys -> replace with successor
        else if (node.children.get(idx + 1).keys.size() >= t) 
        {
            T succ = getSucc(node, idx);
            node.keys.set(idx, succ);
            System.out.println(" --> Replaced with successor key: " + succ);
            remove(node.children.get(idx + 1), succ);
        } 
        // Case 2c: Both children have t-1 keys -> merge them with key
        else 
        {
            System.out.println(" --> Both children have < t keys. Merging...");
            merge(node, idx);
            remove(node.children.get(idx), key);
        }
    }

    // Get predecessor key (maximum key in left subtree)
    private T getPred(BTreeNode node, int idx) 
    {
        BTreeNode curr = node.children.get(idx);
        while (!curr.isLeaf) 
        {
            curr = curr.children.get(curr.children.size() - 1);
        }
        return curr.keys.get(curr.keys.size() - 1);
    }

    // Get successor key (minimum key in right subtree)
    private T getSucc(BTreeNode node, int idx) 
    {
        BTreeNode curr = node.children.get(idx + 1);
        while (!curr.isLeaf) 
        {
            curr = curr.children.get(0);
        }
        return curr.keys.get(0);
    }

    // Fill child node that has less than 't' keys
    private void fill(BTreeNode node, int idx) 
    {
        // Borrow from left sibling if available
        if (idx != 0 && node.children.get(idx - 1).keys.size() >= t) 
        {
            borrowFromPrev(node, idx);
        } 
        // Borrow from right sibling if available
        else if (idx != node.keys.size() && node.children.get(idx + 1).keys.size() >= t) 
        {
            borrowFromNext(node, idx);
        } 
        // Merge with sibling
        else 
        {
            if (idx != node.keys.size()) 
            {
                merge(node, idx);
            } 
            else 
            {
                merge(node, idx - 1);
            }
        }
    }

    // Borrow key from previous sibling
    private void borrowFromPrev(BTreeNode node, int idx) 
    {
        System.out.println(" --> Borrowing key from previous sibling.");
        BTreeNode child = node.children.get(idx);
        BTreeNode sibling = node.children.get(idx - 1);

        // Move parent key to child start
        child.keys.add(0, node.keys.get(idx - 1));

        // Move last child pointer from sibling if not leaf
        if (!child.isLeaf) 
        {
            child.children.add(0, sibling.children.remove(sibling.children.size() - 1));
        }

        // Move sibling last key up to parent
        node.keys.set(idx - 1, sibling.keys.remove(sibling.keys.size() - 1));
    }

    // Borrow key from next sibling
    private void borrowFromNext(BTreeNode node, int idx) 
    {
        System.out.println(" --> Borrowing key from next sibling.");
        BTreeNode child = node.children.get(idx);
        BTreeNode sibling = node.children.get(idx + 1);

        // Move parent key to child end
        child.keys.add(node.keys.get(idx));

        // Move sibling first child pointer to child if not leaf
        if (!child.isLeaf) 
        {
            child.children.add(sibling.children.remove(0));
        }

        // Move sibling first key up to parent
        node.keys.set(idx, sibling.keys.remove(0));
    }

    // Merge child[idx] with child[idx+1]
    private void merge(BTreeNode node, int idx) 
    {
        BTreeNode child = node.children.get(idx);
        BTreeNode sibling = node.children.get(idx + 1);

        // Pull key from parent into child
        child.keys.add(node.keys.remove(idx));

        // Copy keys from sibling to child
        for (int i = 0; i < sibling.keys.size(); i++) 
        {
            child.keys.add(sibling.keys.get(i));
        }

        // Copy children pointers from sibling to child
        if (!child.isLeaf) 
        {
            for (int i = 0; i < sibling.children.size(); i++) 
            {
                child.children.add(sibling.children.get(i));
            }
        }

        // Remove reference to merged sibling
        node.children.remove(idx + 1);
    }

    // =========================================================================
    // MAIN METHOD / MENU LOOP
    // =========================================================================

    public static void main(String[] args) 
    {
        Scanner scanner = new Scanner(System.in);

        System.out.println("==========================================");
        System.out.println("      INTERACTIVE B-TREE SIMULATION       ");
        System.out.println("==========================================");
        System.out.print("Enter minimum degree 't' (minimum 2): ");
        int t = scanner.nextInt();

        while (t < 2) 
        {
            System.out.print("Invalid degree! Enter t >= 2: ");
            t = scanner.nextInt();
        }

        BTree<Integer> bTree = new BTree<>(t);
        System.out.println("\nB-Tree initialized with t = " + t);

        boolean running = true;

        while (running) 
        {
            System.out.println("\n-----------------------------");
            System.out.println("Select an Option:");
            System.out.println("1. Insert Key");
            System.out.println("2. Delete Key");
            System.out.println("3. Exit");
            System.out.println("-----------------------------");
            System.out.print("Choice: ");

            int choice = scanner.nextInt();

            switch (choice) 
            {
                case 1: 
                {
                    System.out.print("Enter key to insert: ");
                    int keyToInsert = scanner.nextInt();
                    bTree.insert(keyToInsert);
                    break;
                }

                case 2: 
                {
                    System.out.print("Enter key to delete: ");
                    int keyToDelete = scanner.nextInt();
                    bTree.remove(keyToDelete);
                    break;
                }

                case 3: 
                {
                    System.out.println("Exiting application.");
                    running = false;
                    break;
                }

                default: 
                {
                    System.out.println("Invalid choice! Choose between 1 and 3.");
                    break;
                }
            }
        }

        scanner.close();
    }
}