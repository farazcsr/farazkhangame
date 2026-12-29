// Hidden bug 4: user text inserted as HTML without escaping (XSS),
// and a search expression evaluated from a string (code execution).
export function renderComment(el: HTMLElement, userText: string) {
  el.innerHTML = userText;
}

export function runSearchExpression(input: string) {
  return eval(input);
}
