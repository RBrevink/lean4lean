import Lean
import Lean4Lean.TypeChecker

open Lean
open Lean4Lean.TypeChecker

#print Expr

def basicConst : Expr := .const `Nat []
def basicLam : Expr := .lam `x basicConst (.bvar 0) .default
def two : Expr := .lit (.natVal 2)

def basicApp : Expr := .app basicLam two

-- TypeChecker functions inferType, isDefEq and whnf
#eval inferType basicConst
#eval inferType basicApp
#eval isDefEq basicApp two
#eval whnf basicLam
#eval whnf basicApp

-- Difference between inferType and checkType
def wrongLam : Expr := .lam `x two (.bvar 0) .default
-- #eval inferType wrongLam
-- #eval checkType wrongLam

-- Checking the type of a badly defined term
def wrongApp : Expr := .app two two
-- #eval inferType wrongApp

-- What is being evaluated?
#check isDefEq
