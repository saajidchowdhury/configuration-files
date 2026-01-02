# .bash_profile

# Get the aliases and functions
if [ -f ~/.bashrc ]; then
	. ~/.bashrc
fi

# User specific environment and startup programs

PATH=$PATH:$HOME/bin:/gpfs/software/molpro-2023.2/bin
GLOBIGNORE=".:.." #hidden files in ducks

export PATH
export GLOBIGNORE

alias rm='rm -i'
alias v='vim '
alias p='python3' #python
alias s='source '
alias m='molden'
alias sb='sbatch'
alias sq='squeue -o "%.7i  %.12P  %.5Q  %.6q  %.19j  %.8u  %.10a  %.2t  %.10M  %.10L  %.4C  %.3D  %.6m  %.12R" -S t'
alias sqj='sq | grep -E "jepe|class_che"'
alias sj='sqj'
alias su='sq -u saachowdhury'
alias sac='sacct --starttime 2014-07-01 --format=JobID,Jobname%19,partition,state,time,start,end,elapsed,ncpus,nodelist | tail -n 200'
#alias sac='sacct --starttime 2014-07-01 --format=time,start,end,elapsed,JobID,Jobname%19,partition,state,ncpus,nodelist | tail -n 200'
#alias sac='sacct --starttime 2014-07-01 --format=JobID,Jobname%19,partition,state,time,start,end,elapsed,ncpus,nodelist'
alias suc='sacct --starttime 2025-01-01 --format=end,Jobname%19,JobID,partition,state,time,start,elapsed,ncpus,nodelist | sort -h | tail -n 500' #84
alias ducks='du -cksh * | sort -hr | head -n 50'
alias ducka='du -ckah | sort -hr | head -n 50'
alias si='sinfo | grep "idle"'
alias q='/usr/lpp/mmfs/bin/mmlsquota --block-size auto -j saachowdhury-home -v mmfs1' #quota
alias sc='scontrol show job > sc.txt'
alias sr='srun -J testing -N 1 -p hbm-long-96core --ntasks-per-node=96 --time=02:00 --pty bash'
alias srl='srun -J testing -N 1 -p long-28core --ntasks-per-node=28 --time=02:00 --pty bash'
alias co='find . -type f | wc -l' #count 
alias ch='cd /gpfs/scratch/saachowdhury' #cd scratch
alias to='touch ./*; touch ./*/*; touch ./*/*/*'
alias b='~/.bash_profile'
alias c='cat '
alias g='g++ -std=c++17'
alias gr='grep -r'
alias duckf='find . -xdev -type f | cut -d "/" -f 2 | sort | uniq -c | sort -nr | head -n 84'
alias duf='duckf'
alias dus='ducks'
alias venv='source ~/.venvs/myenv/bin/activate'
#sbatch --exclude=myCluster[01-09] myScript.sh
function t() { mv $1 /gpfs/scratch/saachowdhury; } #trash
function gf() { gfortran $@; ./a.out; }

export MKL_NUM_THREADS=1
export OPENBLAS_NUM_THREADS=1
export NUMEXPR_NUM_THREADS=1
export OMP_NUM_THREADS=1
export BLIS_NUM_THREADS=1
