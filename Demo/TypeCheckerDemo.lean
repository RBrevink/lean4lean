import Lean
import Lean4Lean.TypeChecker

open Lean
open Lean4Lean.TypeChecker

-- Show the Lean type Expr
#print Expr

-- The type Nat
def natConst : Expr := .const `Nat []

-- fun (x : Nat) => x
def idLam : Expr := .lam `x natConst (.bvar 0) .default

-- fun (x y : Nat) => x
def firstLam : Expr := .lam `x natConst (.lam `y natConst (.bvar 1) .default) .default

-- fun {α : Type} (x : α) => x
def implicitLam :  Expr := .lam `α
                            (.sort (Level.succ Level.zero))
                            (.lam `x (.bvar 0) (.bvar 0) .default)
                            .implicit

-- The literals 2 and 3
def two : Expr := .lit (.natVal 2)
def three : Expr := .lit (.natVal 3)

-- id two
def basicApp : Expr := .app idLam two

-- first two three
def firstApp : Expr := .app (.app firstLam two) three

-- TypeChecker functions inferType, isDefEq and whnf

-- Type(Nat) = Sort_1
#eval inferType natConst

-- Type(basicApp) = Nat
#eval inferType basicApp

-- Type(implicitLam) = π (α : Sort_1), α -> α
#eval inferType implicitLam

-- (id two) ≡ two
#eval isDefEq basicApp two

-- (first two three) ≡ two
#eval isDefEq firstApp two

-- id -> id
#eval whnf idLam

-- (id two) -> two
#eval whnf basicApp

-- Difference between inferType and checkType
def wrongLam : Expr := .lam `x two (.bvar 0) .default
-- #eval inferType wrongLam
-- #eval checkType wrongLam

-- Infering the type of a badly defined term
def wrongApp : Expr := .app two two
-- #eval inferType wrongApp
-- #eval whnf wrongApp

-- What is being evaluated?
#check isDefEq
