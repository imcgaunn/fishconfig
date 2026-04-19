function fbr --description 'fuzzy-select a git branch and check it out'
    set -l branch_selected (git branch -a | fzf | string trim)
    test -z "$branch_selected"; and return 1

    set -l branch_basename $branch_selected
    if string match -q 'remotes/*' -- $branch_selected
        echo "remote branch - checkout basename"
        set branch_basename (string replace 'remotes/origin/' '' -- $branch_selected)
        echo "branch basename: $branch_basename"
    end
    git checkout $branch_basename
end
