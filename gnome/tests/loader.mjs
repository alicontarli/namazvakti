export function resolve(specifier, context, nextResolve) {
    if (specifier === 'gi://GLib') {
        return {
            url: 'data:text/javascript,export default { get_language_names: () => ["tr_TR", "en_US"] };',
            shortCircuit: true,
        };
    }
    return nextResolve(specifier, context);
}
