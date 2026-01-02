alias ls='ls -h --color=auto'
alias rm='rm -i'
alias v='vim '
alias g='g++ -std=c++23'
alias p='python3'
alias p2='python2'
alias pp='arch -x86_64 python3'
alias s='ssh -X saachowdhury@login.seawulf.stonybrook.edu'
alias sm='ssh -X saachowdhury@milan.seawulf.stonybrook.edu'
alias smr='ssh -X saachowdhury@milan.seawulf.stonybrook.edu'
alias sd='ssh -X debroglie@10.1.144.184'
alias l='latexmk -quiet -pdf -pvc' #-c
alias so='source '
alias lynx='lynx -accept_all_cookies'
alias ducks='du -cksh * | sort -hr | head -n 50'
alias co='find . -type f | wc -l' #count
alias z='~/.zprofile'
alias c='cat '
alias gr='grep -r --color=auto'
alias ss='swift'
function ma() { /Applications/MATLAB_R2024a.app/bin/matlab -batch "$1"; }
function sf() { scp -r saachowdhury@login.seawulf.stonybrook.edu:/gpfs/home/saachowdhury/"$1" "$1"; } 
       #"sf Li" gets folder/file "Li" from cluster to mac
function sft() { scp -r saachowdhury@login.seawulf.stonybrook.edu:/gpfs/scratch/saachowdhury/"$1" "$1"; }
       #"sft Lit" gets folder/file "Lit" from cluster trash to mac
function se() { scp -r "$@" saachowdhury@login.seawulf.stonybrook.edu:"$@"; } 
       #"se send" sends folder/file "send" from mac to cluster (login)
function sfd() { scp -r debroglie@10.1.144.184:/home/debroglie/Desktop/saajid/"$1" "$1"; }
function sed() { scp -r "$@" debroglie@10.1.144.184:/home/debroglie/Desktop/saajid/"$@"; }
function sem() { scp -r "$@" saachowdhury@milan.seawulf.stonybrook.edu:"$@"; }
       #"sem send" sends folder/file "send" from mac to cluster (milan)
function gf() { gfortran $@; ./a.out; }
function no() { open http://localhost:8080; http-server; } #use Cmd+Shift+R to reload both webpage and styles

export CDPATH=.:/Users/rf/Library/CloudStorage/Dropbox/aasbu/awinter2026:/Users/rf/Library/CloudStorage/Dropbox/acode:/Users/rf/Downloads/:/Users/rf/Library/CloudStorage/Dropbox

export LIBRARY_PATH="$LIBRARY_PATH:/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib" #for gfortran I think

# Setting PATH for Python 3.11
# The original version is saved in .zprofile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.11/bin:${PATH}"
export PATH

# Setting PATH for Python 2.7
# The original version is saved in .zprofile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/2.7/bin:${PATH}"
export PATH

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
