Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209319;
	b=4XDVbJ5Xw82amClGsLAbDJxzWOnTHPktYbIqPYr3FqAlR9qmqiZ4EuXFHKpB+sLkyLDq
	 pnSCwFuLhNRDFmR4NfdbILJ3r/MvthLMtaX2KhMfOFbo+NWFAucu2IMToEZvOBQfQzxky
	 1ptcDrNpswT8DGvPRKkJ0mNfrS7GA4gPTig937oo7+cjacr9+lauSu6d2cQBX/0KilLA9
	 Br5GUHgj+Er+x7vYLMe6oV89oT7TFSk0umnBlSuXug5BulxiXx20KNfPbaaT2hLdGIMy0
	 NSvSWRy/DgNdTQ1KQo81+5/haaS/EDQBtq4SR4tB2TgH0tPHIWm5wDBkOcUdsd10olQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VJeZmoVUussiRmHH9HgmTgfE5e/gUpqfPVo+1EWjpPY=;
	b=sruZBcgK6UYljuA0BjMl4rm4Rfnq8GTjS8NYmrQefUCtd3fMLqG0h58APUFpZGrluW+Y
	 ag+5Xs02aIvu2LlF5rQv77FwvHUkhx9zIDRfGhv4ddm8Ua+3N6pmwXAFL0xj25cZwrjST
	 if+x+KQPz4/7W+s+6n4FjgKZhcm5/ZRXLN1+07mDc66/TzL9SG0ZFTjIIpDZB8+izXOeq
	 a3X5CYMy8pzlMPYaItLaRZ/4Pg0oFKaXL1FhoRJBckGri+gvu3g4WibRl23jT/8Sak65d
	 wwU0eLhlBZ7F0hitwXsgZ3W/paYYtH3ZDqxGZBGH8L6hNAZxdJ5SGA+b+03wDy4Qw4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzGu7OiS;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0230606A322
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 11:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0230606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzGu7OiS
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso3909103a12.3
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 03:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796209317; x=1796814117; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJeZmoVUussiRmHH9HgmTgfE5e/gUpqfPVo+1EWjpPY=;
        b=gzGu7OiSPEsjueLELTS1dy6pZWTDhnseDuHBdtGw3mPwd9LjkY+k1sRZOit91l5ESy
         y489JuhxUNKLX+4K3tGQCYKgVhrek1C7fVWQi0CACpI5RbMeZRTHVpKJujmoL+Q+GsWM
         TTmTVCHLV6y9sk7WgmJAZDo5z6K0hvaiheQtLwkNzkX2u49+5SQDTGPy99hbIDma0Lga
         yweWJfodP3FiQrf1IcxgDhl7TZfXjTxo+S8Dfz+XV8Gr8Q2L6fNZ+lbt3lVFHps4ArY4
         k3mdszHvdJdVLjoGn6ZWJ72Spny4gNfmTmX17qSeXuvGccS/2oYht0ozWCkdZjUjv79Q
         BSeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209317; x=1796814117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJeZmoVUussiRmHH9HgmTgfE5e/gUpqfPVo+1EWjpPY=;
        b=Qj1U1yS8lp9Mlh3BtYH0jRQ3BV6thpa3lSTvdt7nn8Nt/lyJsulvDMqHl56NvftB2n
         sBBW4xsDWPZ4ziydjwpprZa18PsmLpl8QZnyTT8PiNTINbRKkrBGb6Sl7fx7O6PnrQ/w
         Z7OptHTMGC04yEz+MZq8zHkp1iwwfUh26EqWC+yHUAQg6nf5QOhhos6YkcRE4Neh+zaL
         sZURzfT0Ogvcb1i7wvc2VxXBwlC2zakn40fiVSOJ6zFwOaDL5wjXaBrIJABoYzYJb07B
         8McSNN+IfSCp6O8RcA56Nj8caXz8AU8Tu6HmeYVznNUJ26xH0kJo4H0P/JWV51tLqXfY
         ZISg==
X-Forwarded-Encrypted: i=1; AL+hErEjhnEs8/7u5ZqzWEfEfYFge7VH9SMsxVrbaHfM4X1bTQ54o5xHI9meJGAoE5GWXtj7wKJ9jxg=@lists.linux.dev
X-Gm-Message-State: APuU4Z+hRBOLqKsK8p/6C0UJ+6SAWGH1tarNywOMGkH2nryLSaHy4p2D
	Ox9LFnlGWFe3qNt5EWou0Jhda+sdJVW9NnNaW3M3qKvWMddGetRsxEht
X-Gm-Gg: AZFdTZez3v7o49C+YWpKyXtqYJhA1IWkA75s/1D46RhrL+p7g2iRoHUPUrbNxyifa0P
	k9o4pdMtwu5cuXs/FY6U0isMMHRas9nngSS3orGOvnSicf/F07l4So2GQA9HOkNy773hvjsqnxp
	UIx18ic2BHPQThzWJ5PTygUZ6wU1YwOiRBQ+f36bE2pRrRVnc+szk+eValen6BG+FTIvEMtSm6w
	V/6ihCRjRJNcpIRh+rbAiXNxToDN4ejhW5Iv/ZT0bYuqlYbIlv3/BYkHADUIE9x9yqaqE83OIH1
	saXUOPYJuyhWX3R19jRhScWIUCaaPifjiS8LW+5xlVYmtXxIXMKSKGtNY1a+dCGVD2pHIem2/u3
	7KEICDYYpqk0ozAS1Tx1dqnFSs97VU4rrH22rzfFbpWvqCtImaSRhDV3KjR3GoilUefxtmWAXt2
	Y32hDURy9wczxG9+iOQXABaQQgEwW1E4vyT4JXX8qfMuiMAgzuD8zAsx09RFk+CY7VhreIq+Gj4
	iamrBRbrbDLZSlWz70GtgStYVM1H0ckIORTUOGnvOIcQ82Wvtiuoel5j7SeDuRlAkW3aELi/XAU
	vnjEtbdxBbpyP3Z6QV86Ay2vNs16dvrwySVKZnmcU6Dl59/5
X-Received: by 2002:a05:6402:1941:b0:6ba:7b46:7885 with SMTP id 4fb4d7f45d1cf-6ba7b468283mr23852342a12.11.1796209317073;
        Wed, 02 Dec 2026 03:01:57 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm16490184a12.31.2026.12.02.03.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:01:56 -0800 (PST)
Date: Wed, 2 Dec 2026 12:01:55 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>, 
	jfs-discussion@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org, kees@kernel.org, yun.zhou@windriver.com, 
	syzkaller-bugs@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH v2] jfs: reject inconsistent aggregate metadata
Message-ID: <drq5tv3maqdjly55hqvplvog4ig4l3o3j4q5krvatpilwbh4dy@geao3tgkmvcb>
References: <odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh>

Hi Dave,

I am following up on the JFS txLock fix. 
The issue is easily reproducible on the latest mainline.
With [PATCH v2] its not.
Details in Testing section in PATCH v2 diff description.

[PATCH v2] is rebased onto current mainline and tested after it got really old (31 days).
Could you please take a look?

Kind Regards,
BART CHRONOWSKI
