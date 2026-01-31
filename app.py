import altair as alt
import logging
import pandas as pd
import streamlit as st

st.write(dict(st.context.cookies))

if st.user.is_logged_in:
    if st.button("Log out"):
        st.logout()
    st.write("Logged in")
else:
    if st.button("Log in with Google"):
        st.login()
    st.write("Not logged in")

