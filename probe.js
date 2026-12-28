export default {
  async fetch() {
    return new Response('tiny-ok', { headers: { 'Content-Type': 'text/plain' } });
  },
};
